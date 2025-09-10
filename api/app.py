
from flask import Flask, request, jsonify
# TODO: Import Groq or OpenRouter client

app = Flask(__name__)

@app.route('/ask', methods=['POST'])
def ask():
    # TODO: Get prompt from request
    # TODO: Call LLaMA 3 with the prompt
    # TODO: Return the formatted response
    return jsonify({'response': 'This is a dummy response from the Flask API.'})

if __name__ == '__main__':
    app.run(debug=True)
