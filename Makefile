.PHONY: build run docker-build clean

build:
	mvn clean package -DskipTests

run:
	MONGO_URL=mongodb://localhost:27017/orders AMQP_HOST=localhost mvn spring-boot:run

docker-build:
	docker build -t kaldevops14.azurecr.io/roboshop-orders:${GITHUB_SHA} .

docker-push:
	docker push kaldevops14.azurecr.io/roboshop-orders:${GITHUB_SHA}

clean:
	mvn clean
