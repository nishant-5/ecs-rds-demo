from flask import Flask, send_from_directory
import os
# ... existing imports & code ...

app = Flask(__name__, static_folder="static")

@app.route("/")
def index_page():
    return send_from_directory("static", "index.html")
