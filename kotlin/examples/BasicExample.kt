// Example: credentials come from HITECHCLOUD_TOKEN.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-storage-kotlin:0.2.1.
package vn.hitechcloud.kotlin.storage.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.storage.ApiException
import vn.hitechcloud.kotlin.storage.Storage

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = Storage()
        try {
            val result = client.services.service()
            println(result)
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}
