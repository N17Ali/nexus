namespace Nexus.Domain.Entities;

public class Site : BaseEntity
{
    private readonly List<ProductionEntry> _productionEntries = [];
    private Site() { }
    public Site(string name)
    {
        if (string.IsNullOrWhiteSpace(name)) throw new ArgumentException("Site name cannot be empty.", nameof(name));
        Name = name;
    }
    public string Name { get; private set; } = string.Empty;
    public IReadOnlyCollection<ProductionEntry> ProductionEntries => _productionEntries.AsReadOnly();
    public void UpdateName(string newName)
    {
        if (string.IsNullOrWhiteSpace(newName)) throw new ArgumentException("Site name cannot be empty.", nameof(newName));
        Name = newName;
    }
}