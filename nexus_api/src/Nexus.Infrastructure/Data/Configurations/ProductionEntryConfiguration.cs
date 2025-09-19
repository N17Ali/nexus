namespace Nexus.Infrastructure.Data.Configurations;

using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using Nexus.Domain.Entities;

public class ProductionEntryConfiguration : IEntityTypeConfiguration<ProductionEntry>
{
    public void Configure(EntityTypeBuilder<ProductionEntry> builder)
    {
        builder.HasKey(pe => pe.Id);
        builder.HasOne(pe => pe.Site).WithMany(s => s.ProductionEntries).HasForeignKey(pe => pe.SiteId).OnDelete(DeleteBehavior.Restrict);
        builder.HasIndex(pe => new { pe.SiteId, pe.Year, pe.Month }).IsUnique().HasFilter("IsDeleted = 0");
        builder.Property(pe => pe.Production).HasPrecision(18, 4);
        builder.Property(pe => pe.ProductionPlan).HasPrecision(18, 4);
        builder.Property(pe => pe.Feed).HasPrecision(18, 4);
        builder.Property(pe => pe.FeedPlan).HasPrecision(18, 4);
        builder.HasQueryFilter(e => !e.IsDeleted);
    }
}