# Stage 1: Build React + Vite frontend
FROM node:22-alpine AS frontend-build
WORKDIR /app/frontend
COPY workflowx-frontend/package*.json ./
RUN npm ci
COPY workflowx-frontend/ ./
ENV VITE_API_BASE_URL=/api
RUN npm run build

# Stage 2: Build Spring Boot backend with embedded frontend static files
FROM maven:3.9-eclipse-temurin-17 AS backend-build
WORKDIR /app/backend
COPY workflowx-backend/pom.xml ./
COPY workflowx-backend/src ./src
COPY --from=frontend-build /app/frontend/dist ./src/main/resources/static
RUN mvn -B -DskipTests package

# Stage 3: Minimal runtime image
FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=backend-build /app/backend/target/workflowx-backend-0.0.1-SNAPSHOT.jar app.jar
EXPOSE 8080
CMD ["java", "-Xms64m", "-Xmx256m", "-XX:MaxMetaspaceSize=160m", "-jar", "app.jar"]
