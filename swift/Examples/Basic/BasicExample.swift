// Example: credentials come from HITECHCLOUD_AI_KEY.
// Run: swift run HiTechCloudAiExample
import Foundation
import HiTechCloudAi

@main
struct BasicExample {
    static func main() async {
        do {
            let client = try Ai()
            let result = try await client.models.listModels()
            print(result)
        } catch let error as APIError {
            print("HTTP \(error.status) \(error.code ?? ""): \(error.message)")
        } catch {
            print(error)
        }
    }
}
