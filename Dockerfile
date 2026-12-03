# Etapa 1: compilar el .jar con la imagen oficial de Maven y Java 17
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn -B clean package -DskipTests

# Etapa 2: imagen final con el JRE oficial de Java 17
FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /app/target/inventarioapi-0.0.1-SNAPSHOT.jar app.jar
EXPOSE 8080
CMD ["java", "-jar", "app.jar"]
