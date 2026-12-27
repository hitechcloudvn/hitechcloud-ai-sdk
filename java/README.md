# HiTechCloud AI Hub — AI Gateway — Java SDK

Maven coordinates: `vn.hitechcloud:hitechcloud-ai:0.2.0` (Java 17+).

```java
AiClient client = ClientOptions.builder()
    .apiKey(System.getenv("HITECHCLOUD_AI_KEY"))
    .build();
```

Build and test: `mvn -B test`. See the repository [README](../README.md) for the full guide.
