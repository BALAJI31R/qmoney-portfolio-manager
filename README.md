# QMoney - Portfolio Manager

A stock portfolio management application that reads trade data from JSON files, fetches real-time stock prices from the Tiingo API, and calculates annualized returns for investment analysis.

## Overview

QMoney helps investors analyze their portfolio performance by:

1. Reading portfolio trades from a JSON file
2. Fetching historical stock price data from Tiingo API
3. Calculating total and annualized returns for each stock
4. Sorting stocks by performance

## Tech Stack

- Java 11
- Spring Web (RestTemplate)
- Jackson with JSR310 (JSON/date handling)
- Log4j2
- Gradle
- JUnit 5
- Mockito

## Project Structure

```
qmoney/src/main/java/com/crio/warmup/stock/
├── PortfolioManagerApplication.java  # Main application & CLI entry
├── dto/
│   ├── PortfolioTrade.java           # Trade input model
│   ├── AnnualizedReturn.java         # Return calculation result
│   ├── TiingoCandle.java             # Tiingo API response model
│   ├── Candle.java                   # Price candle interface
│   └── TotalReturnsDto.java          # Intermediate DTO
├── portfolio/
│   ├── PortfolioManager.java         # Manager interface
│   ├── PortfolioManagerImpl.java     # Implementation
│   └── PortfolioManagerFactory.java  # Factory for creating managers
└── log/
    └── UncaughtExceptionHandler.java
```

## Key Features

- **JSON Parsing** — Read portfolio trades from JSON files
- **REST API Integration** — Fetch stock prices from Tiingo API
- **Annualized Return Calculation** — `(1 + totalReturn) ^ (1 / years) - 1`
- **Factory Pattern** — PortfolioManagerFactory for flexible instantiation
- **Modular Design** — Refactored from monolithic to layered architecture

## Build & Run

```bash
# Build the project
./gradlew build

# Run tests
./gradlew test

# Run specific test
./gradlew test --tests PortfolioManagerApplicationTest.testCalculateAnnualizedReturn
```

## Input Format

Trades are provided as a JSON file (e.g., `trades.json`):

```json
[
  {
    "symbol": "AAPL",
    "quantity": 10,
    "purchaseDate": "2020-01-01"
  }
]
```

## Author

Balaji R — Crio.Do
