using System.Collections.ObjectModel;

namespace Nexus.Domain.Entities;

public static class Permissions
{
    public const string ViewUsers = "Permissions.Users.View";
    public const string ManageUsers = "Permissions.Users.Manage";
    public const string ViewRoles = "Permissions.Roles.View";
    public const string ManageRoles = "Permissions.Roles.Manage";
    public const string ViewSites = "Permissions.Sites.View";
    public const string ManageSites = "Permissions.Sites.Manage";
    public const string ViewProduction = "Permissions.Production.View";
    public const string ManageProduction = "Permissions.Production.Manage";

    public static ReadOnlyCollection<string> AllPermissions { get; } = new(
    [
        ViewUsers, ManageUsers, ViewRoles, ManageRoles, ViewSites, ManageSites, ViewProduction, ManageProduction
    ]);
}