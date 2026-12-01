# Dockerfile
# Estágio 1: Compilação (Build) usando o SDK completo do .NET 9
FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /src
# Copia apenas o arquivo de projeto primeiro para aproveitar o cache de camadas
COPY ["CaririLogApi.csproj", "./"]
RUN dotnet restore "CaririLogApi.csproj"
# Copia o restante do código-fonte e publica os binários otimizados
COPY . .
RUN dotnet publish "CaririLogApi.csproj" -c Release -o /app/publish /p:UseAppHost=false
# Estágio 2: Execução (Runtime) usando apenas a imagem leve do ASP.NET 9
FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS final
WORKDIR /app
COPY --from=build /app/publish .
# Segurança (Encontro 3): Executa com o usuário não-root nativo das imagens .NET (UID 1654)
USER $APP_UID
# Expõe a porta padrão não privilegiada do ASP.NET Core em contêineres
EXPOSE 8080
ENTRYPOINT ["dotnet", "CaririLogApi.dll"]
