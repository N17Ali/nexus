namespace Nexus.Application.Profiles;

using AutoMapper;
using Nexus.Application.DTOs;
using Nexus.Domain.Entities;

public class MappingProfiles : Profile
{
    public MappingProfiles()
    {
        CreateMap<Site, SiteDto>().ReverseMap();

        CreateMap<ProductionEntry, ProductionEntryDto>()
            .ForMember(dest => dest.SiteName, opt => opt.MapFrom(src => src.Site != null ? src.Site.Name : string.Empty));

        CreateMap<CreateUserDto, ApplicationUser>();

        CreateMap<ApplicationUser, UserDto>()
            .ForMember(dest => dest.Permissions, opt => opt.Ignore()).ReverseMap();
    }
}