// Example: credentials come from HITECHCLOUD_AI_KEY.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-ai-kotlin:0.2.0.
package vn.hitechcloud.kotlin.ai.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.ai.ApiException
import vn.hitechcloud.kotlin.ai.Ai

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = Ai()
        try {
            val result = client.models.listModels()
            println(result)
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}
