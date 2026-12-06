# Campusly online demo for Render (or any Docker host).
# It compiles the Java source, then starts the web server. The host sets PORT; the server listens on it.
FROM eclipse-temurin:17-jdk
WORKDIR /app
COPY . .
RUN mkdir -p out output uploads && javac -encoding UTF-8 -d out $(find src -name "*.java")
CMD ["java", "-Djava.awt.headless=true", "-cp", "out", "app.Main"]
