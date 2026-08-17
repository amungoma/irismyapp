# Use an official lightweight Python image
FROM python:3.9-slim

# Set the working directory within the container
WORKDIR /app

# Copy the requirements file and install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy all remaining application files to the container
COPY . .

# Expose port 5000 for the Flask API
EXPOSE 5000

# Execute the application
CMD ["python", "app.py"]