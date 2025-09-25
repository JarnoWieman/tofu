
import json
import os
import boto3

def lambda_handler(event, context):
    table_name = os.environ.get("TABLE_NAME")
    dynamodb = boto3.resource("dynamodb")
    table = dynamodb.Table(table_name)

    # Example: Save data with PK and SK from event or static for demo
    item = {
        "PK": event.get("PK", "defaultPK"),
        "SK": event.get("SK", "defaultSK"),
        "data": event.get("data", "example data")
    }
    table.put_item(Item=item)

    return {
        "statusCode": 200,
        "body": json.dumps({"message": "Data saved", "item": item}),
        "headers": {
            "Content-Type": "application/json",
            "Access-Control-Allow-Origin": "*",
            "Access-Control-Allow-Methods": "GET,OPTIONS",
            "Access-Control-Allow-Headers": "Content-Type"
        }
    }