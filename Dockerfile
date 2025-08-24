# Use the official .NET 9 SDK for building
FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build

WORKDIR /app

# Copy the csproj first and restore
COPY SignalRChatServer/SignalRChatServer.csproj ./
RUN dotnet restore SignalRChatServer.csproj

# Copy the rest of the source code
COPY SignalRChatServer/. ./SignalRChatServer

# Publish the app
RUN dotnet publish SignalRChatServer/SignalRChatServer.csproj -c Release -o out

# Use .NET 9 runtime for the final image
FROM mcr.microsoft.com/dotnet/aspnet:9.0
WORKDIR /app
COPY --from=build /app/out .

ENV ASPNETCORE_URLS=http://+:5000
EXPOSE 5000

ENTRYPOINT ["dotnet", "SignalRChatServer.dll"]
