import json

def handler(event, context):
    words = json.loads(event["body"])["words"]

    result = ""
    for i, w in enumerate(words):
        result += w[i]

    return {
        "statusCode": 200,
        "body": json.dumps({"result": result})
    }
