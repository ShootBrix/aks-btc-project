# Dmitri Gordienko 04/02/2026

# This is a simple Python application that fetches the current Bitcoin price from Binance's public API every minute and prints it to the console.
# It also calculates and prints the average price every 10 minutes.

import requests
import time
import sys

prices = []

def fetch_bitcoin():
    try:
        # Using Binance's public API instead of the dead Coindesk one
        response = requests.get("https://api.binance.com/api/v3/ticker/price?symbol=BTCUSDT", timeout=5)
        response.raise_for_status()
        
        # Binance JSON is much simpler: {"symbol":"BTCUSDT","price":"67000.00"}
        price = float(response.json()['price'])
        prices.append(price)
        
        # Flush output so Docker logs pick it up immediately
        print(f"Current BTC Price: ${price:,.2f}", flush=True)
        
        if len(prices) % 10 == 0:
            avg = sum(prices[-10:]) / 10
            print(f"--- 10-Minute Average: ${avg:,.2f} ---", flush=True)
            
    except Exception as e:
        print(f"Error fetching data: {e}", file=sys.stderr, flush=True)

if __name__ == "__main__":
    print("Starting Bitcoin Tracker...", flush=True)
    while True:
        fetch_bitcoin()
        time.sleep(60)
