// Example (not a test): credentials come from HITECHCLOUD_AI_KEY.
package vn.hitechcloud.ai;

final class Example {
    private Example() {}

    public static void main(String[] args) {
        AiClient client = AiClient.fromEnvironment();
        try {
            System.out.println(client.models().listModels());
        } catch (ApiException e) {
            System.err.println("HTTP " + e.getStatus() + " " + e.getCode() + ": " + e.getMessage());
        }
    }
}
