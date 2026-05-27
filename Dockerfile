# Use an official lightweight Python runtime as a base image
FROM python:3.11-slim

# Set the working directory inside the container
WORKDIR /app

# Copy requirements.txt first to leverage Docker's build cache
COPY requirements.txt .

# Install the dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the Flask application file
COPY app.py .

# Expose port 5000 for the Flask application
EXPOSE 5000

# Define the command to run the application on startup
CMD ["python", "app.py"]
