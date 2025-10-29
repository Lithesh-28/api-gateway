# Step 1: Use lightweight OpenJDK image
FROM openjdk:21-jdk-slim

# Step 2: Set working directory inside container
WORKDIR /app

# Step 3: Copy built JAR into the container
COPY target/api-gateway-0.0.1-SNAPSHOT.jar api-gateway.jar

# Step 4: Expose the port your gateway runs on (commonly 8080)
EXPOSE 8080

# Step 5: Start the Spring Boot app
ENTRYPOINT ["java", "-jar", "api-gateway.jar"]
