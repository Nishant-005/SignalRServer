# Use .NET 9 SDK for building
FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /app

# Copy only the csproj first and restore
COPY SignalRChatServer/SignalRChatServer.csproj ./
RUN dotnet restore SignalRChatServer.csproj

# Copy only source files (exclude bin and obj)
COPY SignalRChatServer/*.cs ./
COPY SignalRChatServer/Controllers ./Controllers
COPY SignalRChatServer/Hub ./Hub
COPY SignalRChatServer/Models ./Models
COPY SignalRChatServer/Properties ./Properties
# ... add any other folders containing your code

# Publish
RUN dotnet publish SignalRChatServer.csproj -c Release -o out

# Use .NET 9 runtime
FROM mcr.microsoft.com/dotnet/aspnet:9.0
WORKDIR /app
COPY --from=build /app/out .

ENV ASPNETCORE_URLS=http://+:5000
EXPOSE 5000

ENTRYPOINT ["dotnet", "SignalRChatServer.dll"]
