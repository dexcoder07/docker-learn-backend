FROM maven:3.6-openjdk-8-slim AS base
WORKDIR /app
COPY . .
RUN mvn clean install -DskipTests

FROM adoptopenjdk:8u212-b03-jdk-hotspot AS deploy
WORKDIR /app
COPY --from=base /app/target/*.jar /app/app.jar
EXPOSE 8080
ENTRYPOINT ["java","-jar","/app/app.jar"]
