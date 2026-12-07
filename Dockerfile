# Etapa 1: compila el jar con Maven y Java 21
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn -q dependency:go-offline
COPY src ./src
RUN mvn -q -DskipTests package

# Etapa 2: imagen liviana que solo ejecuta el jar
FROM amazoncorretto:21-alpine-jdk
COPY --from=build /app/target/monitoreo-pruaba-tecnica-techford-0.0.1-SNAPSHOT.jar app.jar

ENTRYPOINT [ "java","-jar","/app.jar" ]
