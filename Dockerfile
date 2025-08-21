# Use the AWS Lambda Python 3.12 base image for x86_64 architecture
FROM public.ecr.aws/lambda/python:3.12-x86_64

# Install requirements
COPY requirements.txt ./
RUN pip install -r requirements.txt

# Copy function code
COPY src/ ./

# Set the CMD to your handler
CMD [ "invoke.lambda_handler" ]