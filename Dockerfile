# Use official Python image
FROM python:3.12-slim

# Set working directory
WORKDIR /app

# Copy requirements file
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy requirements and app files
COPY app.py .

# Expose the port the app runs on
EXPOSE 5001

# Command to run the app
CMD ["python", "app.py"]