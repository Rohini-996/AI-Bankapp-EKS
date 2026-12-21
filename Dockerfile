FROM eclipse-temurin:21-jre-alpine

WORKDIR /app

RUN apk update && apk upgrade --no-cache && \
    addgroup -S spring && adduser -S spring -G spring

# Copy the JAR and set ownership
COPY --chown=spring:spring target/*.jar app.jar

# Switch to the non-root user
USER spring

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"] 

