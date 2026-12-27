// Example (not a test): credentials come from HITECHCLOUD_TOKEN.
package vn.hitechcloud.storage;

final class Example {
    private Example() {}

    public static void main(String[] args) {
        StorageClient client = StorageClient.fromEnvironment();
        try {
            System.out.println(client.services().service());
        } catch (ApiException e) {
            System.err.println("HTTP " + e.getStatus() + " " + e.getCode() + ": " + e.getMessage());
        }
    }
}
