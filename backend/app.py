from flask import Flask, request, jsonify
import boto3
from botocore.exceptions import ClientError
import os

app = Flask(__name__)

# Get region from environment or use x`default
AWS_REGION = os.getenv("AWS_REGION", "us-east-1")

# Connect to DynamoDB
dynamodb = boto3.resource("dynamodb", region_name=AWS_REGION)
table = dynamodb.Table("Votes")

@app.route('/api/vote', methods=['POST'])
def vote():
    data = request.get_json()
    animal = data.get("animal")
    if animal not in ["dog", "cat"]:
        return jsonify({"error": "Invalid choice"}), 400

    try:
        # Increment count atomically
        table.update_item(
            Key={'animal': animal},
            UpdateExpression="ADD #count :inc",
            ExpressionAttributeNames={'#count': 'count'},
            ExpressionAttributeValues={':inc': 1},
            ReturnValues="UPDATED_NEW"
        )
        return jsonify({"message": f"Voted for {animal}!"}), 200
    except ClientError as e:
        return jsonify({"error": str(e)}), 500


@app.route('/api/results', methods=['GET'])
def results():
    try:
        dog = table.get_item(Key={'animal': 'dog'}).get('Item', {'count': 0})
        cat = table.get_item(Key={'animal': 'cat'}).get('Item', {'count': 0})
        return jsonify({
            "dog": int(dog.get("count", 0)),
            "cat": int(cat.get("count", 0))
        })
    except ClientError as e:
        return jsonify({"error": str(e)}), 500


@app.route('/api/health', methods=['GET'])
def health():
    try:
        # Simple check to ensure we can query
        table.get_item(Key={'animal': 'dog'})
        return jsonify({"status": "healthy"}), 200
    except Exception as e:
        return jsonify({"status": "unhealthy", "error": str(e)}), 500


if __name__ == '__main__':
    app.run(host="0.0.0.0", port=8088)
