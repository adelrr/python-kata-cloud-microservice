import json

def handler(event, context):
    body = json.loads(event["body"])
    costs = body["costs"]
    items = body["items"]
    tax = body["tax"]

    total = sum(costs[i] for i in items if i in costs)
    total = round(total * (1 + tax), 2)

    return {
        "statusCode": 200,
        "body": json.dumps({"total": total})
    }
