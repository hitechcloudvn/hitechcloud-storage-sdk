# HiTechCloud Storage — Java SDK

Maven coordinates: `vn.hitechcloud:hitechcloud-storage:0.3.0` (Java 17+).

```java
StorageClient client = ClientOptions.builder()
    .apiKey(System.getenv("HITECHCLOUD_TOKEN"))
    .build();
```

Build and test: `mvn -B test`. See the repository [README](../README.md) for the full guide.
