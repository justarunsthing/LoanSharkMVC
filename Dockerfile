FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /src

COPY MVCSiteTemplate.csproj .
RUN dotnet restore MVCSiteTemplate.csproj

COPY . .
RUN dotnet publish MVCSiteTemplate.csproj -c Release -o /app/publish --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS final
WORKDIR /app

COPY --from=build /app/publish .

ENV ASPNETCORE_ENVIRONMENT=Production

ENTRYPOINT ["dotnet", "MVCSiteTemplate.dll"]
