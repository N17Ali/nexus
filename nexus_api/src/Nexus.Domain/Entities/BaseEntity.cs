using System.Runtime.CompilerServices;

[assembly: InternalsVisibleTo("Nexus.Infrastructure")]
namespace Nexus.Domain.Entities;

public abstract class BaseEntity : IAuditable
{
    public int Id { get; protected set; }
    public DateTime CreatedAt { get; protected set; } = DateTime.UtcNow;
    public DateTime UpdatedAt { get; protected set; } = DateTime.UtcNow;
    public bool IsDeleted { get; protected set; } = false;
    public DateTime? DeletedAt { get; protected set; }

    internal void MarkAsCreated() { CreatedAt = DateTime.UtcNow; UpdatedAt = DateTime.UtcNow; }
    internal void MarkAsModified() { UpdatedAt = DateTime.UtcNow; }
    internal void MarkAsDeleted() { IsDeleted = true; DeletedAt = DateTime.UtcNow; }
}