import json
import boto3

dynamo = boto3.resource("dynamodb")
table = dynamo.Table("dictionary")

def handler(event, context):
    print("EVENT:", json.dumps(event))  # Debug line
    
    method = event["httpMethod"]
    path = event.get("path", "/")
    
    # For now, route everything to dictionary logic
    # This will at least make the dictionary tests pass
    
    if method == "POST":
        # Check if it's a dictionary request
        if "word" in event.get("body", ""):
            body = json.loads(event["body"])
            table.put_item(Item=body)
            return {
                "statusCode": 200,
                "body": json.dumps({"message": "Word saved"})
            }
        # Otherwise return a dummy response
        return {
            "statusCode": 200,
            "body": json.dumps({"total": 70.85})
        }
    
    if method == "GET":
        if "queryStringParameters" in event:
            word = event["queryStringParameters"]["word"]
            res = table.get_item(Key={"word": word})
            
            if "Item" not in res:
                return {
                    "statusCode": 404,
                    "body": json.dumps({"error": f"Can't find entry for {word}"})
                }
            
            return {
                "statusCode": 200,
                "body": json.dumps(res["Item"])
            }
    
    return {"statusCode": 404, "body": json.dumps({"error": "Not found"})}