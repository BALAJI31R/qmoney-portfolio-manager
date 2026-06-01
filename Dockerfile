FROM gradle:7.4.2-jdk11 AS build

WORKDIR /app
COPY . .
RUN chmod +x gradlew && ./gradlew :qmoney:installDist -x test --no-daemon

FROM eclipse-temurin:11-jre-alpine

WORKDIR /app
COPY --from=build /app/qmoney/build/install/qmoney ./

ENTRYPOINT ["./bin/qmoney"]
