/**
 * Basic Example - Patent Search API
 *
 * This example demonstrates how to use the Patent Search API.
 * Make sure to set your API key in the .env file or replace '[YOUR_API_KEY]' below.
 */

require('dotenv').config();
const patentsearchAPI = require('../index.js');

// Initialize the API client
const api = new patentsearchAPI({
    api_key: process.env.API_KEY || '[YOUR_API_KEY]'
});

// Example query
var query = {
  q: "solid state battery",
  assignee: "Toyota",
  inventor: "Jane Smith",
  cpc: "H01M10",
  yearFrom: 2020,
  yearTo: 2026,
  limit: 10,
  page: 1
};

// Make the API request using callback
console.log('Making request to Patent Search API...\n');

api.execute(query, function (error, data) {
    if (error) {
        console.error('Error occurred:');
        if (error.error) {
            console.error('Message:', error.error);
            console.error('Status:', error.status);
        } else {
            console.error(JSON.stringify(error, null, 2));
        }
        return;
    }

    console.log('Response:');
    console.log(JSON.stringify(data, null, 2));
});
