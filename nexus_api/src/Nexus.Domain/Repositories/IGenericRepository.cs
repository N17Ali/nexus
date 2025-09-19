namespace Nexus.Domain.Repositories;

using System.Linq.Expressions;
using Nexus.Domain.Entities;

public interface IGenericRepository<TEntity> where TEntity : BaseEntity
{
    Task<IList<TEntity>> GetAllAsync(Expression<Func<TEntity, bool>>? expression = null, Func<IQueryable<TEntity>, IOrderedQueryable<TEntity>>? orderBy = null, List<string>? includes = null);
    Task<(IList<TEntity> Items, int TotalCount)> GetPagedListAsync(int pageNumber, int pageSize, List<string>? includes = null);
    Task<TEntity?> GetAsync(Expression<Func<TEntity, bool>> expression, List<string>? includes = null);
    Task AddAsync(TEntity entity);
    Task AddRangeAsync(IEnumerable<TEntity> entities);
    Task RemoveAsync(int id);
    void RemoveRange(IEnumerable<TEntity> entities);
}