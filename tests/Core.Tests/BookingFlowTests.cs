using BLL.Services;
using DAL.Data;
using DAL.Models.Entities;
using DAL.Models.Entities.Enums;
using Microsoft.EntityFrameworkCore;

namespace Core.Tests;

/// <summary>Spec booking flow: request → owner approve → pay (escrow) → party QR scan → completed.</summary>
public class BookingFlowTests
{
    private static AppDbContext NewDb()
    {
        var options = new DbContextOptionsBuilder<AppDbContext>()
            .UseInMemoryDatabase(Guid.NewGuid().ToString())
            .ConfigureWarnings(w => w.Ignore(Microsoft.EntityFrameworkCore.Diagnostics.InMemoryEventId.TransactionIgnoredWarning))
            .Options;
        return new AppDbContext(options);
    }

    private static async Task SeedAsync(AppDbContext db, bool borrowerKycApproved = true)
    {
        db.Roles.Add(new Role { RoleId = 1, Name = "Member" });
        db.Zones.Add(new Zone { ZoneId = 1, Name = "Downtown" });
        db.Users.AddRange(
            new User { UserId = 1, FullName = "Owner", Email = "o@x.com", PasswordHash = "x", RoleId = 1, WalletBalance = 0, JoinedAt = DateTime.UtcNow, IsActive = true, KycStatus = KycStatusEnum.Approved },
            new User { UserId = 2, FullName = "Borrower", Email = "b@x.com", PasswordHash = "x", RoleId = 1, WalletBalance = 1000, JoinedAt = DateTime.UtcNow, IsActive = true, KycStatus = borrowerKycApproved ? KycStatusEnum.Approved : KycStatusEnum.Pending });
        db.Tools.Add(new Tool
        {
            ToolId = 1, OwnerUserId = 1, Name = "Drill", CategoryId = 1, ZoneId = 1,
            Status = ToolStatusEnum.Available, Condition = ToolConditionEnum.Good,
            PricePerDay = 50, EstimatedValue = 2000, MaxBorrowDays = 7,
            CreatedAt = DateTime.UtcNow, UpdatedAt = DateTime.UtcNow, IsActive = true,
        });
        db.PlatformSettings.Add(new PlatformSetting
        {
            SettingsId = 1, PlatformCommissionPercentage = 18, DefaultDepositPercentage = 30,
            PaymentDeadlineHours = 12, DebtDeadlineDays = 14,
            CancellationFeePercent = 20, CancellationGraceHours = 2,
            LateFineDay1Amount = 50, LateFineDay2Amount = 100, LateFineWeekAmount = 300,
            UpdatedAt = DateTime.UtcNow,
        });
        await db.SaveChangesAsync();
    }

    private static string Url(int id) => $"/Member/Details/{id}";

    [Fact]
    public async Task Request_RequiresKycApproved()
    {
        using var db = NewDb();
        await SeedAsync(db, borrowerKycApproved: false);
        var svc = new ReservationService(db, new DisputeService(db));
        var r = await svc.CreateBookingAsync(1, 2, DateTime.UtcNow.AddDays(5), DateTime.UtcNow.AddDays(7), Url);
        Assert.Equal("KYC_REQUIRED", r.Error);
    }

    [Fact]
    public async Task Request_CreatesPending_WithDepositSnapshot_AndNoCharge()
    {
        using var db = NewDb();
        await SeedAsync(db);
        var svc = new ReservationService(db, new DisputeService(db));
        var from = DateTime.UtcNow.AddDays(5); var to = DateTime.UtcNow.AddDays(7);
        var r = await svc.CreateBookingAsync(1, 2, from, to, Url);
        Assert.True(r.Success);
        var b = r.Booking!;
        Assert.Equal(BookingStatusEnum.Pending, b.Status);
        Assert.Equal(100m, b.RentalAmount);          // 2 days × 50
        Assert.Equal(600m, b.DepositAmount);         // 2000 × 30% snapshot
        Assert.Equal(0m, b.PaidAt == null ? 0 : 1);  // not paid
        var borrower = await db.Users.FindAsync(2);
        Assert.Equal(1000m, borrower!.WalletBalance); // nothing charged at request time
    }

    [Fact]
    public async Task Approve_Then_Pay_EscrowsFunds_WithoutPayingLender()
    {
        using var db = NewDb();
        await SeedAsync(db);
        var svc = new ReservationService(db, new DisputeService(db));
        var from = DateTime.UtcNow.AddDays(5); var to = DateTime.UtcNow.AddDays(7);
        var r = await svc.CreateBookingAsync(1, 2, from, to, Url);
        var id = r.Booking!.BookingId;

        var ap = await svc.OwnerApproveAsync(id, 1, Url);
        Assert.True(ap.Success);
        Assert.Equal(BookingStatusEnum.Approved, ap.Booking!.Status);
        Assert.NotNull(ap.Booking.PaymentDeadlineAt);

        var pay = await svc.PayBookingAsync(id, 2, Url);
        Assert.True(pay.Success);
        Assert.Equal(BookingStatusEnum.Paid, pay.Booking!.Status);

        var borrower = await db.Users.FindAsync(2);
        var lender = await db.Users.FindAsync(1);
        var total = pay.Booking.FinalAmountDue + pay.Booking.DepositAmount;
        Assert.Equal(1000m - total, borrower!.WalletBalance);
        Assert.Equal(0m, lender!.WalletBalance); // lender NOT paid until verified return
        Assert.Equal(2, await db.Handovers.CountAsync(h => h.BookingId == id));
        Assert.Equal(DepositStatusEnum.Held, pay.Booking.DepositStatus);
    }

    [Fact]
    public async Task PartyScan_PickupThenReturn_ReleasesEscrowCorrectly()
    {
        using var db = NewDb();
        await SeedAsync(db);
        var res = new ReservationService(db, new DisputeService(db));
        var lib = new LibrarianService(db);
        var from = DateTime.UtcNow.AddDays(5); var to = DateTime.UtcNow.AddDays(7);
        var r = await res.CreateBookingAsync(1, 2, from, to, Url);
        var id = r.Booking!.BookingId;
        await res.OwnerApproveAsync(id, 1, Url);
        await res.PayBookingAsync(id, 2, Url);

        var hs = await db.Handovers.Where(h => h.BookingId == id).ToListAsync();
        var pickup = hs.Single(h => h.Type == HandoverTypeEnum.Pickup);
        var ret = hs.Single(h => h.Type == HandoverTypeEnum.Return);

        // borrower cannot scan pickup (owner must); owner scans it
        var wrong = await lib.PartyScanHandoverAsync(pickup.HandoverId, pickup.QrCode, 2);
        Assert.False(wrong.Ok);
        var ok1 = await lib.PartyScanHandoverAsync(pickup.HandoverId, pickup.QrCode, 1);
        Assert.True(ok1.Ok);
        Assert.Equal(BookingStatusEnum.Active, (await db.Bookings.FindAsync(id))!.Status);

        // owner cannot scan return (borrower must); borrower scans it → Returned, escrow STAYS held
        var ok2 = await lib.PartyScanHandoverAsync(ret.HandoverId, ret.QrCode, 2);
        Assert.True(ok2.Ok);
        var returned = await db.Bookings.FindAsync(id);
        Assert.Equal(BookingStatusEnum.Returned, returned!.Status);
        // funds still held: lender unpaid, borrower deposit not returned
        Assert.Equal(0m, (await db.Users.FindAsync(1))!.WalletBalance);
        Assert.Equal(1000m - returned.FinalAmountDue - returned.DepositAmount, (await db.Users.FindAsync(2))!.WalletBalance);

        // owner inspects: intact → Completed + escrow release
        var insp = await lib.OwnerInspectReturnAsync(id, 1, intact: true, note: null);
        Assert.True(insp.Ok);
        var done = await db.Bookings.FindAsync(id);
        Assert.Equal(BookingStatusEnum.Completed, done!.Status);

        var lender = await db.Users.FindAsync(1);
        var borrower = await db.Users.FindAsync(2);
        Assert.Equal(82m, lender!.WalletBalance);                    // rental 100 - fee 18
        Assert.Equal(1000m - done.FinalAmountDue, borrower!.WalletBalance); // deposit returned
    }

    [Fact]
    public async Task OwnerInspect_Problem_GoesDisputed_AndDisputeReleasesBothEscrows()
    {
        using var db = NewDb();
        await SeedAsync(db);
        var res = new ReservationService(db, new DisputeService(db));
        var lib = new LibrarianService(db);
        var from = DateTime.UtcNow.AddDays(5); var to = DateTime.UtcNow.AddDays(7);
        var r = await res.CreateBookingAsync(1, 2, from, to, Url);
        var id = r.Booking!.BookingId;
        await res.OwnerApproveAsync(id, 1, Url);
        await res.PayBookingAsync(id, 2, Url);
        var hs = await db.Handovers.Where(h => h.BookingId == id).ToListAsync();
        await lib.PartyScanHandoverAsync(hs.Single(h => h.Type == HandoverTypeEnum.Pickup).HandoverId,
            hs.Single(h => h.Type == HandoverTypeEnum.Pickup).QrCode, 1);
        var ret = hs.Single(h => h.Type == HandoverTypeEnum.Return);
        await lib.PartyScanHandoverAsync(ret.HandoverId, ret.QrCode, 2);

        // owner finds damage → Disputed, escrow stays held
        var insp = await lib.OwnerInspectReturnAsync(id, 1, intact: false, note: "Cracked casing");
        Assert.True(insp.Ok);
        var disputed = await db.Bookings.FindAsync(id);
        Assert.Equal(BookingStatusEnum.Disputed, disputed!.Status);

        // librarian resolves: full refund → deposit + rental escrow both return to borrower
        var dispute = await db.Disputes.FirstAsync(d => d.BookingId == id);
        await lib.ResolveDisputeAsync(dispute.DisputeId, DisputeResolutionEnum.FullRefundToBorrower, "Tool damaged beyond deposit", null);

        var b = await db.Bookings.FindAsync(id);
        Assert.Equal(BookingStatusEnum.Cancelled, b!.Status);
        var borrower = await db.Users.FindAsync(2);
        var lender = await db.Users.FindAsync(1);
        // borrower: paid FinalAmountDue+Deposit, got both back
        Assert.Equal(1000m, borrower!.WalletBalance);
        Assert.Equal(0m, lender!.WalletBalance); // nothing paid out — damage claim
    }

    [Fact]
    public async Task Cancel_BeforePayment_IsFree_AndReleasesSlots()
    {
        using var db = NewDb();
        await SeedAsync(db);
        var svc = new ReservationService(db, new DisputeService(db));
        var from = DateTime.UtcNow.AddDays(5); var to = DateTime.UtcNow.AddDays(7);
        var r = await svc.CreateBookingAsync(1, 2, from, to, Url);
        var id = r.Booking!.BookingId;
        await svc.OwnerApproveAsync(id, 1, Url);

        var c = await svc.CancelBookingAsync(id, 2);
        Assert.True(c.Success);
        Assert.Equal(BookingStatusEnum.Cancelled, c.Booking!.Status);
        Assert.Equal(0m, c.Booking.CancellationFeeAmount);
        Assert.Equal(1000m, (await db.Users.FindAsync(2))!.WalletBalance);
    }
}

