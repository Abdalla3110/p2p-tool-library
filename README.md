# P2P Tool Library

A peer-to-peer tool-rental platform built with **ASP.NET Core MVC** (.NET 10) and **SQL Server**. Members list tools for rent and borrow from each other; librarians, technicians, and admins run the platform through role-based dashboards.

## Features

- **Booking lifecycle** — request (Pending) → **owner approves** → borrower pays within 12h → QR handover → return verified "سليمة" → escrow released (rental − commission to owner, deposit back to borrower)
- **Escrow & wallet** — rental + deposit held until verified return; withdrawal limited to available balance (debt settled first); debt tracking with deadlines and escalation
- **KYC** — ID + selfie stored outside wwwroot (`App_Data/kyc`), served only to the assigned zone librarian or admin; required for booking requests and tool listing
- **Owner inbox** — approve/reject requests, auto-reject overlapping pendings, 12-hour payment deadline with hourly expiry job
- **Cancellation matrix** — free before payment, 2h grace after payment, 20% fee after, no refund same-day start
- **Late returns** — fixed fines from settings (day 1 / day 2 / week), deposit covers first, overflow becomes debt, 7-day freeze
- **Disputes & damage reports** — evidence, comments thread, librarian resolution (50/50 or up to 500 EGP), escalation
- **Review complaints** — members report abusive reviews; librarians hide (not delete)
- **Search** — category/zone/price/date filters + distance search within 5 km with manual fallback
- **Insurance claims, suspensions, broadcasts, promotions, referrals, ratings, revenue reports**
- **SignalR chat** (opens after payment), notifications, hourly background jobs (booking expiry, payment deadline, late-return fines, debt escalation)

## Solution structure

```
├── P2PToolLibrary.PL/            Web project: Program.cs, 5 controllers, Razor views, wwwroot, appsettings
├── P2PToolLibrary.BLL/           Class library: Interfaces, Services, Jobs, ViewModels, Dependencies (AddBLL)
├── P2PToolLibrary.DAL/           Class library: Entities, Configurations, Contexts (AppDbContext), Migrations, Repositories, Dependencies (AddDAL)
├── tests/Core.Tests/             xUnit tests (EF Core InMemory)
├── database/schema.sql           Database source of truth
└── docs/ROADMAP.md               Feature roadmap
```

Dependency direction: `PL → BLL → DAL`. DI is wired via `services.AddDAL(config).AddBLL()` in Program.cs.
Repositories (`IRepository<T>` + `IUnitOfWork`) live in `P2PToolLibrary.DAL/Repositories`.

Controllers are thin — all data access and business rules live in BLL services.

## Prerequisites

- [.NET 10 SDK](https://dotnet.microsoft.com/download)
- SQL Server (local instance on `localhost:1433`)

## Run

```bash
# 1. Create the database (SQL Server)
#    Run database/schema.sql in SSMS / sqlcmd against your instance,
#    or let EF create it: dotnet ef database update

# 2. Update the connection string in appsettings.json if needed
#    "Server=localhost;Database=P2PToolLibrary;Trusted_Connection=True;TrustServerCertificate=True"

# 3. Run
dotnet run --project P2PToolLibrary.PL --urls http://localhost:5080
```

Or double-click `start.bat` on Windows.

## Test

```bash
dotnet test
```

## Test accounts (dev seed)

| Role        | Email                        | Password      |
|-------------|------------------------------|---------------|
| Member      | test@example.com             | NewPass@123   |
| Librarian   | librarian@toolshare.local    | Lib@12345     |
| Technician  | tech@toolshare.local         | Tech@12345    |
| Admin       | admin@toolshare.local        | Lib@12345     |

Each role lands on its own dashboard after login (`/Member`, `/Library`, `/Admin`).

## Regression check

`regression.ps1` hits all ~70 routes as guest/member/librarian/tech/admin and reports status codes:

```powershell
.\regression.ps1
```
