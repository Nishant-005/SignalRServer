# =========================
# Stage 1: Build
# =========================
FROM mcr.microsoft.com/dotnet/sdk:6.0 AS build
WORKDIR /app

# Copy the csproj first and restore dependencies
COPY SignalRChatServer/SignalRChatServer.csproj ./
RUN dotnet restore

# Copy all source code
COPY SignalRChatServer/. ./

# Publish the app in Release mode
RUN dotnet publish -c Release -o out

# =========================
# Stage 2: Runtime
# =========================
FROM mcr.microsoft.com/dotnet/aspnet:6.0
WORKDIR /app

# Copy published files from the build stage
COPY --from=build /app/out .

# Set the entrypoint
ENTRYPOINT ["dotnet", "SignalRChatServer.dll"]
