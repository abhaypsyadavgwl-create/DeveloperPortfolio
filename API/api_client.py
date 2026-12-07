#!/usr/bin/env python3
"""Fetch a sample JSON record from JSONPlaceholder."""

import json
import sys
from urllib.error import URLError, HTTPError
from urllib.request import Request, urlopen

API_URL = "https://jsonplaceholder.typicode.com/posts/1"


def main():
    request = Request(API_URL, headers={"User-Agent": "DeveloperPortfolio/1.0"})
    try:
        with urlopen(request, timeout=15) as response:
            status_code = response.status
            payload = json.loads(response.read().decode("utf-8"))
    except (HTTPError, URLError, TimeoutError) as error:
        print(f"API request failed: {error}")
        sys.exit(1)
    except json.JSONDecodeError:
        print("The API returned invalid JSON.")
        sys.exit(1)

    print(f"HTTP status: {status_code}")
    print(f"Title: {payload.get('title', 'N/A')}")
    print(f"Body: {payload.get('body', 'N/A')}")

    with open("api_response.json", "w", encoding="utf-8") as file:
        json.dump(payload, file, indent=4, ensure_ascii=False)

    print("Full response saved to api_response.json")


if __name__ == "__main__":
    main()
