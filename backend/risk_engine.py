# Risk Engine Microservice Stub
import json
import random

# Mock database of historical rainfall for regions
# Region ID -> Average 30-day rainfall (mm)
HISTORICAL_DATA = {
    "region_a": 45,
    "region_b": 12, # Drought prone
}

def calculate_premium(region_id, coverage_amount):
    """
    Calculates premium based on risk.
    """
    avg_rainfall = HISTORICAL_DATA.get(region_id, 30)
    
    # Simple logic: Less rain = Higher Risk = Higher Premium
    risk_factor = 0.05
    if avg_rainfall < 20:
        risk_factor = 0.15
        
    premium = coverage_amount * risk_factor
    return premium

def lambda_handler(event, context):
    """
    AWS Lambda style handler for the API
    """
    # Parse request
    # ...
    
    # Calculate
    premium = calculate_premium("region_b", 1000)
    
    return {
        'statusCode': 200,
        'body': json.dumps({'premium': premium, 'currency': 'USDC'})
    }

if __name__ == "__main__":
    print("Risk Engine Stub Running...")
    print(f"Quote for Region B (1000 USDC coverage): {calculate_premium('region_b', 1000)} USDC")
