namespace Nexus.Infrastructure.Data;

using Microsoft.AspNetCore.Identity.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore;
using Nexus.Domain.Entities;
using System.Reflection;

public class ApplicationDbContext(DbContextOptions<ApplicationDbContext> options) : IdentityDbContext<ApplicationUser>(options)
{
    public DbSet<Site> Sites { get; set; }
    public DbSet<ProductionEntry> ProductionEntries { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);
        modelBuilder.ApplyConfigurationsFromAssembly(Assembly.GetExecutingAssembly());

        var seedDate = new DateTime(2025, 1, 1, 0, 0, 0, DateTimeKind.Utc);

        modelBuilder.Entity<Site>().HasData(
            new { Id = 1, Name = "Tehran", CreatedAt = seedDate, UpdatedAt = seedDate, IsDeleted = false, DeletedAt = (DateTime?)null },
            new { Id = 2, Name = "Isfahan", CreatedAt = seedDate, UpdatedAt = seedDate, IsDeleted = false, DeletedAt = (DateTime?)null },
            new { Id = 3, Name = "Mashhad", CreatedAt = seedDate, UpdatedAt = seedDate, IsDeleted = false, DeletedAt = (DateTime?)null },
            new { Id = 4, Name = "Tabriz", CreatedAt = seedDate, UpdatedAt = seedDate, IsDeleted = false, DeletedAt = (DateTime?)null },
            new { Id = 5, Name = "Yazd", CreatedAt = seedDate, UpdatedAt = seedDate, IsDeleted = false, DeletedAt = (DateTime?)null },
            new { Id = 6, Name = "Kerman", CreatedAt = seedDate, UpdatedAt = seedDate, IsDeleted = false, DeletedAt = (DateTime?)null }
        );
    }

    public override Task<int> SaveChangesAsync(CancellationToken cancellationToken = default)
    {
        ApplyAuditInformation();
        return base.SaveChangesAsync(cancellationToken);
    }

    private void ApplyAuditInformation()
    {
        var entries = ChangeTracker.Entries().Where(e => e.Entity is BaseEntity && (e.State == EntityState.Added || e.State == EntityState.Modified || e.State == EntityState.Deleted));
        foreach (var entry in entries)
        {
            var baseEntity = (BaseEntity)entry.Entity;
            switch (entry.State)
            {
                case EntityState.Added: baseEntity.MarkAsCreated(); break;
                case EntityState.Modified: baseEntity.MarkAsModified(); break;
                case EntityState.Deleted: entry.State = EntityState.Modified; baseEntity.MarkAsDeleted(); break;
            }
        }
    }
}