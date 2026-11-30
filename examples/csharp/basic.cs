/*
 * Patent Search API - Basic Usage Example
 *
 * This example demonstrates the basic usage of the Patent Search API.
 * API Documentation: https://docs.apiverve.com/ref/patentsearch
 */

using System;
using System.Net.Http;
using System.Text;
using System.Text.Json;
using System.Threading.Tasks;
using System.Linq;

namespace APIVerve.Examples
{
    class PatentSearchExample
    {
        private static readonly string API_KEY = Environment.GetEnvironmentVariable("APIVERVE_API_KEY") ?? "YOUR_API_KEY_HERE";
        private static readonly string API_URL = "https://api.apiverve.com/v1/patentsearch";

        /// <summary>
        /// Make a GET request to the Patent Search API
        /// </summary>
        static async Task<JsonDocument> CallPatentSearchAPI()
        {
            try
            {
                using var client = new HttpClient();
                client.DefaultRequestHeaders.Add("x-api-key", API_KEY);

                // Query parameters
                var queryParams &#x3D; new Dictionary&lt;string, string&gt; { [&quot;q&quot;] &#x3D; &quot;solid state battery&quot;, [&quot;assignee&quot;] &#x3D; &quot;Toyota&quot;, [&quot;inventor&quot;] &#x3D; &quot;Jane Smith&quot;, [&quot;cpc&quot;] &#x3D; &quot;H01M10&quot;, [&quot;yearFrom&quot;] &#x3D; 2020, [&quot;yearTo&quot;] &#x3D; 2026, [&quot;limit&quot;] &#x3D; 10, [&quot;page&quot;] &#x3D; 1 };

                var queryString = string.Join("&",
                    queryParams.Select(kvp => $"{kvp.Key}={Uri.EscapeDataString(kvp.Value)}"));
                var url = $"{API_URL}?{queryString}";

                var response = await client.GetAsync(url);

                // Check if response is successful
                response.EnsureSuccessStatusCode();

                var responseBody = await response.Content.ReadAsStringAsync();
                var data = JsonDocument.Parse(responseBody);

                // Check API response status
                if (data.RootElement.GetProperty("status").GetString() == "ok")
                {
                    Console.WriteLine("✓ Success!");
                    Console.WriteLine("Response data: " + data.RootElement.GetProperty("data"));
                    return data;
                }
                else
                {
                    var error = data.RootElement.TryGetProperty("error", out var errorProp)
                        ? errorProp.GetString()
                        : "Unknown error";
                    Console.WriteLine($"✗ API Error: {error}");
                    return null;
                }
            }
            catch (HttpRequestException e)
            {
                Console.WriteLine($"✗ Request failed: {e.Message}");
                return null;
            }
        }

        static async Task Main(string[] args)
        {
            Console.WriteLine("📤 Calling Patent Search API...\n");

            var result = await CallPatentSearchAPI();

            if (result != null)
            {
                Console.WriteLine("\n📊 Final Result:");
                Console.WriteLine(result.RootElement.GetProperty("data"));
            }
            else
            {
                Console.WriteLine("\n✗ API call failed");
            }
        }
    }
}
