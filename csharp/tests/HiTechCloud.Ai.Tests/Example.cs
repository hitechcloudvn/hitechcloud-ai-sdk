// Example (not a test): credentials come from HITECHCLOUD_AI_KEY.
using System;
using System.Threading.Tasks;
using HiTechCloud.Ai;

namespace HiTechCloud.Ai.Tests
{
    internal static class Example
    {
        public static async Task RunAsync()
        {
            var client = new AiClient();
            try
            {
                Console.WriteLine(await client.Models.ListModelsAsync());
            }
            catch (ApiException e)
            {
                Console.Error.WriteLine($"HTTP {e.Status} {e.Code}: {e.Message}");
            }
        }
    }
}
