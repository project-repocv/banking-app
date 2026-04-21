# Banking Microservice Application

A complete, production-grade microservice-based banking web application built with Java 21, Spring Boot 3.2, and Docker.

## Architecture Overview

```
┌─────────────────┐     ┌──────────────────┐     ┌─────────────────────┐
│  Auth Service   │────▶│ Account Service  │────▶│ Transaction Service │
│    (8081)       │     │     (8082)       │     │       (8083)        │
│   + PostgreSQL  │     │   + PostgreSQL   │     │    + PostgreSQL     │
│   + JWT Auth    │     │   + Encryption   │     │    + RabbitMQ       │
└─────────────────┘     └──────────────────┘     └─────────────────────┘
                              │
                              ▼
                        ┌─────────────┐
                        │   Frontend  │
                        │    (80)     │
                        └─────────────┘
```

## Services

### 1. Auth Service (Port 8081)
- User registration and authentication
- JWT token issuance and validation
- Refresh token support
- Role-based access control (USER, ADMIN)

### 2. Account Service (Port 8082)
- Account creation and management
- Balance inquiry
- Account ownership validation
- Data encryption at rest (AES-256)

### 3. Transaction Service (Port 8083)
- Deposits and withdrawals
- Fund transfers with SAGA pattern
- Idempotency key support
- Transaction history
- Async notifications via RabbitMQ

## Quick Start

### Prerequisites
- Docker and Docker Compose
- At least 4GB RAM available

### Running the Application

1. Clone and navigate to the project:
```bash
cd banking-app
```

2. Copy environment file:
```bash
cp .env.example .env
```

3. Start all services:
```bash
./run.sh
```

Or manually:
```bash
docker-compose up --build -d
```

### Access Points

| Service | URL | Credentials |
|---------|-----|-------------|
| Frontend Dashboard | http://localhost | Register first |
| Auth Service Swagger | http://localhost:8081/swagger-ui.html | - |
| Account Service Swagger | http://localhost:8082/swagger-ui.html | Bearer token |
| Transaction Service Swagger | http://localhost:8083/swagger-ui.html | Bearer token |
| Prometheus | http://localhost:9090 | - |
| Grafana | http://localhost:3000 | admin/admin123 |
| RabbitMQ Management | http://localhost:15672 | rabbit_user/rabbit_secure_pass |

### Stopping the Application

```bash
./stop.sh
```

To remove all data:
```bash
docker-compose down -v
```

## API Usage Examples

### 1. Register a User
```bash
curl -X POST http://localhost:8081/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "username": "john_doe",
    "email": "john@example.com",
    "password": "SecurePass123!"
  }'
```

### 2. Login
```bash
curl -X POST http://localhost:8081/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "username": "john_doe",
    "password": "SecurePass123!"
  }'
```

### 3. Create Account
```bash
curl -X POST http://localhost:8082/api/accounts \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "type": "CHECKING",
    "initialBalance": 1000.00
  }'
```

### 4. Deposit Funds
```bash
curl -X POST http://localhost:8083/api/transactions/deposit \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "accountNumber": "ACC123456789",
    "amount": 500.00,
    "description": "Initial deposit",
    "idempotencyKey": "unique-key-123"
  }'
```

### 5. Transfer Funds
```bash
curl -X POST http://localhost:8083/api/transactions/transfer \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "sourceAccountNumber": "ACC123456789",
    "destinationAccountNumber": "ACC987654321",
    "amount": 100.00,
    "description": "Payment",
    "idempotencyKey": "transfer-unique-key-456"
  }'
```

## Production Features

### Security
- JWT authentication with HS512 algorithm
- BCrypt password hashing (strength 12)
- AES-256 encryption for sensitive data
- CORS configuration
- Input validation (JSR-380)
- Rate limiting on sensitive endpoints

### Reliability
- Idempotency keys for financial operations (24h TTL)
- SAGA pattern for distributed transactions
- Circuit breakers with Resilience4j
- Pessimistic locking on account updates
- ACID transactions within services

### Observability
- Health checks (`/actuator/health`)
- Prometheus metrics
- Grafana dashboards
- Structured JSON logging
- Distributed tracing ready

### Database
- Flyway migrations
- Connection pooling (HikariCP)
- JPA auditing
- Separate database per service

## Development

### Local Development
```bash
# Start only databases
docker-compose up auth-db account-db transaction-db rabbitmq -d

# Run services locally
cd auth-service && mvn spring-boot:run
cd account-service && mvn spring-boot:run
cd transaction-service && mvn spring-boot:run
```

### Testing
```bash
# Run all tests
mvn test

# Run with Testcontainers
mvn verify
```

## Configuration

All configuration is done via environment variables. See `.env.example` for available options.

### Key Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `JWT_SECRET` | JWT signing secret | (required) |
| `JWT_EXPIRATION_MS` | Token expiration in ms | 900000 |
| `ENCRYPTION_KEY` | AES-256 encryption key (32 chars) | (required) |
| `DB_HOST` | Database host | localhost |
| `DB_PORT` | Database port | 5432 |
| `RABBITMQ_HOST` | RabbitMQ host | localhost |

## Troubleshooting

### Services won't start
1. Check if ports are available: `netstat -tlnp`
2. Verify Docker is running: `docker ps`
3. Check logs: `docker-compose logs -f`

### Database connection errors
1. Ensure database containers are healthy: `docker-compose ps`
2. Check credentials in `.env`

### Memory issues
Increase Docker memory limit to at least 4GB in Docker Desktop settings.

## License

MIT License - See LICENSE file for details.
