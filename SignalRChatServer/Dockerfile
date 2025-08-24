# Use .NET 9 runtime (no SDK needed)
FROM mcr.microsoft.com/dotnet/aspnet:9.0
WORKDIR /app

# Copy the published build folder
COPY ./publish/. .

# Expose the port
ENV ASPNETCORE_URLS=http://+:5000
EXPOSE 5000

# Run the application
ENTRYPOINT ["dotnet", "SignalRServer.dll"]
