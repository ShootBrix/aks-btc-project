
# Use an official lightweight Python image
FROM python:3.11-slim

# Create a non-root user for security
RUN useradd --create-home appuser

# Set the working directory
WORKDIR /home/appuser/app

# Copy dependencies and install them
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the application code
COPY app.py .

# Switch to the non-root user
USER appuser

# Run the application
CMD ["python", "app.py"]