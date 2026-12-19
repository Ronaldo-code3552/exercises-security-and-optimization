#!/bin/sh
#!/bin/sh

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

GITHUB_REPO=$1
DOCKER_IMAGE=$2

echo "$DOCKER_PWD" | docker login -u "$DOCKER_USER" --password-stdin

git clone "https://github.com/$GITHUB_REPO.git" temp_repo

docker build -t "$DOCKER_IMAGE" temp_repo

docker push "$DOCKER_IMAGE"

rm -rf temp_repo