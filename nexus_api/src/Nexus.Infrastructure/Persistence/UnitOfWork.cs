namespace Nexus.Infrastructure.Persistence;

using Nexus.Infrastructure.Data;
using Nexus.Domain.Repositories;

public class UnitOfWork(ApplicationDbContext context) : IUnitOfWork
{
    private readonly ApplicationDbContext _context = context;
    private ISiteRepository? _sites;
    private IProductionEntryRepository? _productionEntries;
    public ISiteRepository Sites => _sites ??= new SiteRepository(_context);
    public IProductionEntryRepository ProductionEntries => _productionEntries ??= new ProductionEntryRepository(_context);

    public Task<int> SaveChangesAsync(CancellationToken cancellationToken = default) => _context.SaveChangesAsync(cancellationToken);
    public void Dispose()
    {
        _context.Dispose();
        GC.SuppressFinalize(this);
    }
}