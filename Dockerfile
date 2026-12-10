
FROM maven:3.9-eclipse-temurin-21 AS builder

WORKDIR /app

COPY pom.xml .
RUN mvn -q dependency:go-offline

COPY src ./src

RUN mvn -q package -DskipTests \
    && cp target/*.jar /app/app.jar


FROM eclipse-temurin:21-jre

WORKDIR /app

COPY --from=0 /app/app.jar /app/app.jar

RUN ls -l /opt/java/openjdk/bin/java \
    && /opt/java/openjdk/bin/java -version

EXPOSE 3000

ENTRYPOINT ["/opt/java/openjdk/bin/java", "-Xmx256m", "-XX:+UseSerialGC", "-jar", "/app/app.jar"]
