namespace Nexus.Infrastructure.Persistence;

using Nexus.Infrastructure.Data;
using Nexus.Domain.Entities;
using Nexus.Domain.Repositories;

public class SiteRepository(ApplicationDbContext context) : GenericRepository<Site>(context), ISiteRepository { }