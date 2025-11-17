## based on ubuntu22.04
FROM ubuntu:22.04

## some arg needed when creating user
ARG UNAME
ARG UID
ARG GID
ARG PASSWORD
ENV USER=${UNAME}
## replace the mirror and install dev package
RUN sed -i 's/ubuntu.com/mirrors.cernet.edu.cn/g' /etc/apt/sources.list 

RUN apt-get update && \
    apt-get install -y sudo curl wget git vim python3 python3-pip tmux fish && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

RUN pip3 config set global.index-url https://mirrors.aliyun.com/pypi/simple/ && \
    pip3 config set install.trusted-host mirrors.aliyun.com

RUN groupadd -g $GID $UNAME || true && \
    useradd -m -s /bin/fish -u $UID -g $GID -G sudo $UNAME && \
    echo "$UNAME:$PASSWORD" | chpasswd && \
    echo "%sudo ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers


WORKDIR /home/${UNAME}
COPY entrypoint.sh /home/tmp/
RUN chmod 777 /home/tmp/entrypoint.sh
USER $UNAME
CMD ["bash", "/home/tmp/entrypoint.sh"]
