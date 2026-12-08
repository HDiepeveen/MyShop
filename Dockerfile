FROM node:24-bookworm-slim AS frontend
WORKDIR /src
COPY frontend/package*.json frontend/
RUN cd frontend && npm ci
COPY version.json ./
COPY frontend/ frontend/
RUN cd frontend && NG_CLI_ANALYTICS=false npm run build

FROM mcr.microsoft.com/dotnet/sdk:10.0 AS backend
WORKDIR /src
COPY backend/ backend/
RUN dotnet publish backend/src/HDWebFramework.Api -c Release -o /out /p:UseAppHost=false

FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
COPY --from=backend /out/ ./
COPY --from=frontend /src/frontend/dist/hdwebframework/browser/ ./wwwroot/
RUN mkdir -p /app/App_Data/keys && chown -R app:app /app/App_Data
USER app
ENV ASPNETCORE_HTTP_PORTS=8080
EXPOSE 8080
ENTRYPOINT ["dotnet", "HDWebFramework.Api.dll"]
