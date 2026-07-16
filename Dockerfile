# Base Image
FROM python:3.9

# Set the Working directory inside the Conatainer
WORKDIR /app

# Copy the requirements file
COPY requirements.txt .

# Install the project dependencies
RUN pip install -r requirements.txt

# Copy the application code inti the Container
COPY . .

# Export the port which the Flask application will be listening on
EXPOSE 5000

# Set the environment variables, if any necessary
#ENV MY_ENV_VAR=value

# Run the Flask Application
CMD ["python", "app.py"]

