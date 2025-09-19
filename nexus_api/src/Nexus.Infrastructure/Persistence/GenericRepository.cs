namespace Nexus.Infrastructure.Persistence;

using System.Linq.Expressions;
using Microsoft.EntityFrameworkCore;
using Nexus.Infrastructure.Data;
using Nexus.Domain.Entities;
using Nexus.Domain.Repositories;

public class GenericRepository<TEntity>(ApplicationDbContext context) : IGenericRepository<TEntity> where TEntity : BaseEntity
{
    private readonly ApplicationDbContext _context = context;
    protected readonly DbSet<TEntity> DbSet = context.Set<TEntity>();

    public async Task AddAsync(TEntity entity) => await DbSet.AddAsync(entity);
    public async Task AddRangeAsync(IEnumerable<TEntity> entities) => await DbSet.AddRangeAsync(entities);
    public async Task<TEntity?> GetAsync(Expression<Func<TEntity, bool>> expression, List<string>? includes = null)
    {
        IQueryable<TEntity> query = DbSet;
        if (includes != null) query = includes.Aggregate(query, (current, include) => current.Include(include));
        return await query.FirstOrDefaultAsync(expression);
    }

    public async Task<IList<TEntity>> GetAllAsync(Expression<Func<TEntity, bool>>? expression = null, Func<IQueryable<TEntity>, IOrderedQueryable<TEntity>>? orderBy = null, List<string>? includes = null)
    {
        IQueryable<TEntity> query = DbSet;
        if (includes != null) query = includes.Aggregate(query, (current, include) => current.Include(include));
        if (expression != null) query = query.Where(expression);
        if (orderBy != null) query = orderBy(query);
        return await query.AsNoTracking().ToListAsync();
    }

    public async Task<(IList<TEntity> Items, int TotalCount)> GetPagedListAsync(int pageNumber, int pageSize, List<string>? includes = null)
    {
        IQueryable<TEntity> query = DbSet;
        if (includes != null) query = includes.Aggregate(query, (current, include) => current.Include(include));
        var totalCount = await query.CountAsync();
        var items = await query.Skip((pageNumber - 1) * pageSize).Take(pageSize).AsNoTracking().ToListAsync();
        return (items, totalCount);
    }

    public async Task RemoveAsync(int id)
    {
        var entity = await DbSet.FindAsync(id);
        if (entity != null) DbSet.Remove(entity);
    }

    public void RemoveRange(IEnumerable<TEntity> entities) => DbSet.RemoveRange(entities);
}