
# Stage 1: Build
FROM maven:3.9-eclipse-temurin-21 AS build

WORKDIR /app

COPY pom.xml .
RUN mvn -q dependency:go-offline

COPY src ./src

RUN mvn -q package -DskipTests \
    && cp target/*.jar app.jar


# Stage 2: Runtime
FROM eclipse-temurin:21-jre

WORKDIR /app

COPY --from=build /app/app.jar /app/app.jar

EXPOSE 3000

CMD ["java", "-Xmx256m", "-XX:+UseSerialGC", "-jar", "/app/app.jar"]
