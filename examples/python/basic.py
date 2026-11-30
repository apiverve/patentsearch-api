"""
Patent Search API - Basic Usage Example

This example demonstrates the basic usage of the Patent Search API.
API Documentation: https://docs.apiverve.com/ref/patentsearch
"""

import os
import requests
import json

API_KEY = os.getenv('APIVERVE_API_KEY', 'YOUR_API_KEY_HERE')
API_URL = 'https://api.apiverve.com/v1/patentsearch'

def call_patentsearch_api():
    """
    Make a GET request to the Patent Search API
    """
    try:
        # Query parameters
        params &#x3D; {&#x27;q&#x27;: &#x27;solid state battery&#x27;, &#x27;assignee&#x27;: &#x27;Toyota&#x27;, &#x27;inventor&#x27;: &#x27;Jane Smith&#x27;, &#x27;cpc&#x27;: &#x27;H01M10&#x27;, &#x27;yearFrom&#x27;: 2020, &#x27;yearTo&#x27;: 2026, &#x27;limit&#x27;: 10, &#x27;page&#x27;: 1}

        headers = {
            'x-api-key': API_KEY
        }

        response = requests.get(API_URL, headers=headers, params=params)

        # Raise exception for HTTP errors
        response.raise_for_status()

        data = response.json()

        # Check API response status
        if data.get('status') == 'ok':
            print('✓ Success!')
            print('Response data:', json.dumps(data['data'], indent=2))
            return data['data']
        else:
            print('✗ API Error:', data.get('error', 'Unknown error'))
            return None

    except requests.exceptions.RequestException as e:
        print(f'✗ Request failed: {e}')
        return None

if __name__ == '__main__':
    print('📤 Calling Patent Search API...\n')

    result = call_patentsearch_api()

    if result:
        print('\n📊 Final Result:')
        print(json.dumps(result, indent=2))
    else:
        print('\n✗ API call failed')
