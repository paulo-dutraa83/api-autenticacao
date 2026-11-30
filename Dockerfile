FROM maven:3.9-eclipse-temurin-25 AS build

WORKDIR /workspace
COPY pom.xml .
COPY src ./src
RUN mvn -B -DskipTests package

FROM eclipse-temurin:25-jre

WORKDIR /app
COPY --from=build --chown=10001:10001 /workspace/target/api-autenticacao-0.0.1-SNAPSHOT.jar app.jar
USER 10001:10001

ENV SPRING_DATASOURCE_URL="jdbc:mysql://mysql:3306/bd-autenticacao?createDatabaseIfNotExist=true&useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=America/Sao_Paulo"
EXPOSE 8082
ENTRYPOINT ["java", "-jar", "/app/app.jar"]