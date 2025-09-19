namespace Nexus.Infrastructure.Persistence;

using Nexus.Infrastructure.Data;
using Nexus.Domain.Entities;
using Nexus.Domain.Repositories;

public class ProductionEntryRepository(ApplicationDbContext context) : GenericRepository<ProductionEntry>(context), IProductionEntryRepository { }