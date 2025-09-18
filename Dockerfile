FROM python:3.12-slim
WORKDIR /app
COPY . .
RUN pip install --no-cache-dir pytest
RUN chmod +x solution.sh run-tests.sh
CMD ["./run-tests.sh"]
