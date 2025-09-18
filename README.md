## Task Description

Implemented a Bash script that accepts a log file in Common Log Format and counts the number of unique IP addresses that made requests in the last 24 hours.

### Sample Log Format
```
192.168.1.100 - - [17/Sep/2025:18:30:25 +0000] "GET /index.html HTTP/1.1" 200 1024
10.0.0.50 - - [17/Sep/2025:19:45:10 +0000] "POST /api/data HTTP/1.1" 201 512
```

## Project Structure
```
ip-analysis-24/
├── solution.sh          # Main script - counts unique IPs in last 24h
├── test-log.txt         # Sample log data for testing
├── tests/
│   └── test_outputs.py  # Python test suite with pytest
├── run-tests.sh         # Test runner script
├── Dockerfile           # Container configuration for Linux environment
└── README.md            # This file
```

## Requirements
- Docker

### Docker Execution

# Build Docker image
```docker build -t ip-analysis-24 .```

# Run containerized tests
```docker run --rm ip-analysis-24```
