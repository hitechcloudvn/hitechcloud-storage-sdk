# HiTechCloud Storage — .NET SDK

NuGet package: `HiTechCloud.Storage` (.NET 8).

```csharp
using HiTechCloud.Storage;

var client = new StorageClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_TOKEN") });
```

Build and test: `dotnet test tests/HiTechCloud.Storage.Tests`. See the repository [README](../README.md) for the full guide.
