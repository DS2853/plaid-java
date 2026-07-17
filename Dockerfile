# Note: This image is also built in CircleCI, so limit references to internal repositories.
FROM maven:3.9.9-eclipse-temurin-17

# Create app directory
WORKDIR /usr/src/app

# Copy app to directory
COPY . /usr/src/app

CMD ["mvn", "-Dmaven.javadoc.skip=true", "verify", "-e"]
