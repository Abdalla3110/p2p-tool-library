using BLL.Jobs;
using BLL.Services;
using Microsoft.Extensions.DependencyInjection;

namespace BLL.Dependencies;

public static class BllServiceCollectionExtensions
{
    public static IServiceCollection AddBLL(this IServiceCollection services)
    {
        services.AddScoped<Interfaces.IAuthService, AuthService>();
        services.AddScoped<Interfaces.IDisputeService, DisputeService>();
        services.AddScoped<Interfaces.IReservationService, ReservationService>();
        services.AddScoped<Interfaces.IToolService, ToolService>();
        services.AddScoped<Interfaces.IMessageService, MessageService>();
        services.AddScoped<Interfaces.INotificationService, NotificationService>();
        services.AddScoped<Interfaces.IUserService, UserService>();
        services.AddScoped<Interfaces.IDepositService, DepositService>();
        services.AddScoped<Interfaces.IPromoCodeService, PromoCodeService>();
        services.AddScoped<Interfaces.ILibrarianService, LibrarianService>();
        services.AddScoped<Interfaces.IMaintenanceService, MaintenanceService>();
        services.AddScoped<Interfaces.IReportService, ReportService>();
        services.AddScoped<Interfaces.IReviewService, ReviewService>();
        services.AddScoped<Interfaces.IPenaltyService, PenaltyService>();
        services.AddScoped<Interfaces.IAuditService, AuditService>();
        services.AddScoped<Interfaces.ICategoryService, CategoryService>();
        services.AddScoped<Interfaces.IToolDocumentService, ToolDocumentService>();
        services.AddScoped<Interfaces.IZoneService, ZoneService>();
        services.AddScoped<Interfaces.IDamageReportService, DamageReportService>();
        services.AddScoped<Interfaces.IClaimService, ClaimService>();
        services.AddScoped<Interfaces.IAdminService, AdminService>();

        services.AddHostedService<LateReturnJob>();
        services.AddHostedService<MaintenanceReminderJob>();

        return services;
    }
}
