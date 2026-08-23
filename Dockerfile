# --- Stage 1: Build stage ---
FROM maven:3.9.6-eclipse-temurin-17-alpine AS builder

WORKDIR /app

# Cache Maven dependencies by copying pom.xml first
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copy source code and build package
COPY src ./src
RUN mvn clean package -DskipTests

# --- Stage 2: Runtime stage ---
FROM eclipse-temurin:17-jre-alpine

WORKDIR /app

# Create data directory for H2 persistent storage
RUN mkdir -p /app/data

# Copy jar from builder stage
COPY --from=builder /app/target/*.jar app.jar

# Expose Spring Boot default port
EXPOSE 8080

# Default environment variables
ENV GEMINI_API_KEY=""

# Run application
ENTRYPOINT ["java", "-jar", "app.jar"]
