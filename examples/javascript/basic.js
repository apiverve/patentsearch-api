/**
 * Patent Search API - Basic Usage Example
 *
 * This example demonstrates the basic usage of the Patent Search API.
 * API Documentation: https://docs.apiverve.com/ref/patentsearch
 */

const API_KEY = process.env.APIVERVE_API_KEY || 'YOUR_API_KEY_HERE';
const API_URL = 'https://api.apiverve.com/v1/patentsearch';

/**
 * Make a GET request to the Patent Search API
 */
async function callPatentSearchAPI() {
  try {
    // Query parameters
    const params &#x3D; new URLSearchParams({
            q: &#x27;solid state battery&#x27;,
            assignee: &#x27;Toyota&#x27;,
            inventor: &#x27;Jane Smith&#x27;,
            cpc: &#x27;H01M10&#x27;,
            yearFrom: 2020,
            yearTo: 2026,
            limit: 10,
            page: 1
        });

    const response = await fetch(`${API_URL}?${params}`, {
      method: 'GET',
      headers: {
        'x-api-key': API_KEY
      }
    });

    // Check if response is successful
    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }

    const data = await response.json();

    // Check API response status
    if (data.status === 'ok') {
      console.log('✓ Success!');
      console.log('Response data:', data.data);
      return data.data;
    } else {
      console.error('✗ API Error:', data.error || 'Unknown error');
      return null;
    }

  } catch (error) {
    console.error('✗ Request failed:', error.message);
    return null;
  }
}

// Run the example
callPatentSearchAPI()
  .then(result => {
    if (result) {
      console.log('\n📊 Final Result:');
      console.log(JSON.stringify(result, null, 2));
    }
  });
