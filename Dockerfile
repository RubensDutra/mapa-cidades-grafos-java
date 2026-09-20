# Stage 1: Build
FROM eclipse-temurin:21-jdk-alpine AS builder

# Install Maven
ARG MAVEN_VERSION=3.9.6
RUN apk add --no-cache bash git

# Set working directory
WORKDIR /build

# Copy pom.xml first for layer caching
COPY pom.xml .
RUN mvn dependency:go-offline -q

# Copy source code
COPY src ./src

# Build the application
RUN mvn package -DskipTests -q

# Stage 2: Runtime
FROM eclipse-temurin:21-jre-alpine

# Create non-root user for security
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

WORKDIR /app

# Copy the jar from builder stage
COPY --from=builder /build/target/*.jar app.jar

# Expose default port (Java applications don't need port exposure for Swing, but good practice)
EXPOSE 8080

# Set user to non-root
USER appuser

# Entry point
ENTRYPOINT ["java", "-jar", "app.jar"]