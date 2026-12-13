# Runtime-only image: Maven already built the JAR on the CI runner,
# so the container needs a JRE, not a full JDK.
# Java 17 matches pom.xml (java.version) and setup-java in the workflow.
FROM eclipse-temurin:17-jre

WORKDIR /app

ARG JAR_FILE=target/*.jar
COPY ${JAR_FILE} app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
