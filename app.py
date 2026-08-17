from flask import Flask, request, jsonify
import pickle
import numpy as np

app = Flask(__name__)

# Load the serialized pickle model
with open('model.pkl', 'rb') as file:
    model = pickle.load(file)

# ... (rest of the Flask code remains exactly the same)