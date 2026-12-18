# Build executable JAR
FROM maven:3-eclipse-temurin-17 AS build
WORKDIR /app

COPY pom.xml ./
RUN mvn --batch-mode dependency:go-offline

COPY src ./src

RUN mvn --batch-mode verify

# Run the application with JRE 17
FROM eclipse-temurin:17-jre AS runtime
WORKDIR /app

COPY --from=build /app/target/devops-demo-0.0.1-SNAPSHOT.jar app.jar

USER 10001:10001
HEALTHCHECK --interval=10s --timeout=3s --start-period=30s --retries=3 \
    CMD curl -fsS "http://127.0.0.1:${SERVER_PORT:-8080}/actuator/health" || exit 1

STOPSIGNAL SIGTERM
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
