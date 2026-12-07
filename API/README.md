# Q3 – CO3: API Interaction with Python

## Objective
Send an HTTP request to a public test API, receive JSON data, and save the response.

## Requirements
- Python 3.9 or later
- Internet connection

This project uses Python's built-in `urllib` and `json` modules, so no third-party package is required.

## Run

```bash
python api_client.py
```

The program requests a sample post from JSONPlaceholder, prints selected fields, and saves the full JSON response as `api_response.json`.

## Files
- `api_client.py` – Python code that makes the API request.
- `sample_response.json` – Example of the JSON response structure. Run the script to fetch the live response.

## Evidence
- [ ] Screenshot of successful Python execution
- [ ] Include the generated `api_response.json`
- [ ] Explain the endpoint, HTTP GET request, status code, and JSON
