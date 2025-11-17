set -e
HOST_UNAME=$(id -un)
HOST_UID=$(id -u)
HOST_GID=$(id -g)
PASSWORD="110119"

echo "  > 用户名 (UNAME): $HOST_UNAME"
echo "  > 用户ID (UID):   $HOST_UID"
echo "  > 组ID (GID):     $HOST_GID"
echo "-------------------------------------"

docker build \
	--no-cache \
	--build-arg UNAME=${HOST_UNAME} \
  	--build-arg UID=${HOST_UID} \
  	--build-arg GID=${HOST_GID} \
  	--build-arg PASSWORD=${PASSWORD} \
	-t dev-container:lastest \
	.