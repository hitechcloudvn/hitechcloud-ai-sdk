# HiTechCloud AI Hub — AI Gateway — .NET SDK

NuGet package: `HiTechCloud.Ai` (.NET 8).

```csharp
using HiTechCloud.Ai;

var client = new AiClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_AI_KEY") });
```

Build and test: `dotnet test tests/HiTechCloud.Ai.Tests`. See the repository [README](../README.md) for the full guide.
