namespace Nexus.Infrastructure.Data.Configurations;

using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using Nexus.Domain.Entities;

public class SiteConfiguration : IEntityTypeConfiguration<Site>
{
    public void Configure(EntityTypeBuilder<Site> builder)
    {
        builder.HasKey(s => s.Id);
        builder.Property(s => s.Name).IsRequired().HasMaxLength(100);
        builder.HasMany(s => s.ProductionEntries).WithOne(pe => pe.Site).HasForeignKey(pe => pe.SiteId);
        builder.HasQueryFilter(e => !e.IsDeleted);
    }
}