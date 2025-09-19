namespace Nexus.Domain.Repositories;

public interface IUnitOfWork : IDisposable
{
    ISiteRepository Sites { get; }
    IProductionEntryRepository ProductionEntries { get; }
    Task<int> SaveChangesAsync(CancellationToken cancellationToken = default);
}
