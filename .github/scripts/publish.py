import os
import sys
import requests
from dotenv import load_dotenv

# Load .env file for local development
load_dotenv()

API_KEY = os.getenv('ROBLOX_API_KEY')
PLACE_ID = os.getenv('ROBLOX_PLACE_ID')
RBXL_PATH = 'MyFirstAIGame.rbxl'

if not API_KEY:
    print("Error: ROBLOX_API_KEY is not set.")
    sys.exit(1)
if not PLACE_ID:
    print("Error: ROBLOX_PLACE_ID is not set.")
    sys.exit(1)

def publish():
    if not os.path.exists(RBXL_PATH):
        print(f"Error: Build file '{RBXL_PATH}' not found.")
        sys.exit(1)
        
    print(f"Publishing {RBXL_PATH} to Roblox Place ID {PLACE_ID}...")
    
    with open(RBXL_PATH, 'rb') as f:
        data = f.read()
        
    url = f'https://apis.roblox.com/places/v1/places/{PLACE_ID}/versions?versionType=Published'
    
    headers = {
        'x-api-key': API_KEY,
        'Content-Type': 'application/octet-stream'
    }
    
    try:
        response = requests.post(url, headers=headers, data=data)
        if response.status_code == 200:
            result = response.json()
            print("Publish succeeded!")
            print(f"New Version Number: {result.get('versionNumber')}")
        else:
            print(f"Publish failed with status code {response.status_code}")
            print(response.text)
            sys.exit(1)
    except Exception as e:
        print(f"An error occurred during publishing: {e}")
        sys.exit(1)

if __name__ == '__main__':
    publish()
