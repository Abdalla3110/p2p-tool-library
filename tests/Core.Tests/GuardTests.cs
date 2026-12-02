using BLL.Services;
using DAL.Data;
using DAL.Models.Entities;
using DAL.Models.Entities.Enums;
using Microsoft.EntityFrameworkCore;

namespace Core.Tests;

public class GuardTests
{
    private static AppDbContext NewDb()
    {
        var options = new DbContextOptionsBuilder<AppDbContext>()
            .UseInMemoryDatabase(Guid.NewGuid().ToString())
            .ConfigureWarnings(w => w.Ignore(Microsoft.EntityFrameworkCore.Diagnostics.InMemoryEventId.TransactionIgnoredWarning))
            .Options;
        return new AppDbContext(options);
    }

    [Fact]
    public async Task DeleteTool_Blocked_WithActiveBooking()
    {
        using var db = NewDb();
        db.Roles.Add(new Role { RoleId = 1, Name = "Member" });
        db.Zones.Add(new Zone { ZoneId = 1, Name = "Z" });
        db.Users.AddRange(
            new User { UserId = 1, FullName = "O", Email = "o@x.com", PasswordHash = "x", RoleId = 1, WalletBalance = 0, JoinedAt = DateTime.UtcNow, IsActive = true, KycStatus = KycStatusEnum.Approved },
            new User { UserId = 2, FullName = "B", Email = "b@x.com", PasswordHash = "x", RoleId = 1, WalletBalance = 100, JoinedAt = DateTime.UtcNow, IsActive = true, KycStatus = KycStatusEnum.Approved });
        db.Tools.Add(new Tool { ToolId = 1, OwnerUserId = 1, Name = "T", CategoryId = 1, ZoneId = 1, Status = ToolStatusEnum.Available, Condition = ToolConditionEnum.Good, PricePerDay = 10, EstimatedValue = 100, CreatedAt = DateTime.UtcNow, UpdatedAt = DateTime.UtcNow, IsActive = true });
        db.Bookings.Add(new Booking { BookingId = 1, ToolId = 1, BorrowerUserId = 2, LenderUserId = 1, PickupDate = DateOnly.FromDateTime(DateTime.UtcNow.AddDays(1)), ReturnDate = DateOnly.FromDateTime(DateTime.UtcNow.AddDays(3)), RentalAmount = 20, DepositAmount = 30, Status = BookingStatusEnum.Paid, CreatedAt = DateTime.UtcNow, UpdatedAt = DateTime.UtcNow });
        await db.SaveChangesAsync();

        var tools = new ToolService(db);
        var r = await tools.DeleteToolAsync(1, 1);
        Assert.False(r.Ok);
        Assert.Equal("ACTIVE_BOOKINGS", r.Error);

        // after booking completes, delete works
        (await db.Bookings.FindAsync(1))!.Status = BookingStatusEnum.Completed;
        await db.SaveChangesAsync();
        var r2 = await tools.DeleteToolAsync(1, 1);
        Assert.True(r2.Ok);
        Assert.False((await db.Tools.FindAsync(1))!.IsActive);
    }

    [Fact]
    public async Task Withdraw_RespectsAvailableBalance_AndSettlesDebtFirst()
    {
        using var db = NewDb();
        db.Roles.Add(new Role { RoleId = 1, Name = "Member" });
        db.Zones.Add(new Zone { ZoneId = 1, Name = "Z" });
        db.Users.Add(new User { UserId = 1, FullName = "U", Email = "u@x.com", PasswordHash = "x", RoleId = 1, WalletBalance = 500, DebtBalance = 200, JoinedAt = DateTime.UtcNow, IsActive = true, KycStatus = KycStatusEnum.Approved });
        await db.SaveChangesAsync();
        var users = new UserService(db);

        // available = 500 - 200 debt = 300; withdrawing 400 must fail
        var tooMuch = await users.WithdrawAsync(1, 400);
        Assert.False(tooMuch.Ok);

        // withdraw 300 → all applied to debt first
        var ok = await users.WithdrawAsync(1, 300);
        Assert.True(ok.Ok);
        var u = await db.Users.FindAsync(1);
        Assert.Equal(200m, u!.WalletBalance);   // 500 - 300
        Assert.Equal(0m, u.DebtBalance);        // 200 debt settled first
        Assert.Equal(200m, ok.DebtSettled); // all 200 debt settled, 100 paid out
    }
}
