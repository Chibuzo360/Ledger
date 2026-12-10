
# Stage 2: Runtime
FROM eclipse-temurin:21-jre

WORKDIR /app

COPY --from=build /app/app.jar /app/app.jar

# Verify Java exists during image construction
RUN test -x /opt/java/openjdk/bin/java \
    && /opt/java/openjdk/bin/java -version

EXPOSE 3000

ENTRYPOINT ["/opt/java/openjdk/bin/java", "-Xmx256m", "-XX:+UseSerialGC", "-jar", "/app/app.jar"]
