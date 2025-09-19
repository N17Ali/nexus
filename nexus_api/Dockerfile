# Stage 1: Build the application
FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /src

COPY ["src/", "."]

# Restore, build, and publish the API project.
WORKDIR "/src/Nexus.Api"
RUN dotnet publish "Nexus.Api.csproj" -c Release -o /app/publish /p:UseAppHost=false

# Stage 2: Create the final runtime image
FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS final
WORKDIR /app
COPY --from=build /app/publish .

# Expose the port the app will listen on for HTTP traffic
EXPOSE 8080

# Define the entry point for the container
ENTRYPOINT ["dotnet", "Nexus.Api.dll"]
