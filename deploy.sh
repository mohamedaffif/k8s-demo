set -e

NAME=k8s-demo-api
USERNAME=nassir143
IMAGE=$USERNAME/$NAME:latest

echo "Building Docker image..."
docker build -t $IMAGE .
echo "Pushing Docker image to registry..."
docker push $IMAGE

echo "Applying Kubernetes deployment..."
kubectl apply -f k8s/deployment.yml
kubectl apply -f k8s/service.yml

echo "Getting pods"
kubectl get pods

echo "Getting services"
kubectl get services

echo "fetching the main service"
kubectl get service $NAME-service