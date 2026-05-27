from flask import Flask

app = Flask(__name__)

@app.route('/')
def hello_world():
    return 'Hello, World!'

if __name__ == '__main__':
    # Host 0.0.0.0 is required for the container to be accessible externally
    app.run(host='0.0.0.0', port=5000)
