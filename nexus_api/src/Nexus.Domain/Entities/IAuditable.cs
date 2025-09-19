namespace Nexus.Domain.Entities;

public interface IAuditable
{
    DateTime CreatedAt { get; }
    DateTime UpdatedAt { get; }
    bool IsDeleted { get; }
    DateTime? DeletedAt { get; }
}