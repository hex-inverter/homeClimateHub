FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    python3 python3-pip python3-venv

RUN echo "deb [trusted=yes] https://dl.espressif.com/dl/eim/apt/ stable main" | tee /etc/apt/sources.list.d/espressif.list && \
    apt-get update && \
    apt-get install -y eim-cli

RUN eim install && echo "EIM installed" && echo "This is hanging because docker is committing huge ESP-IDF layer. Just wait..."

SHELL ["/bin/bash", "-c"]


WORKDIR /project

RUN echo 'source "/root/.espressif/tools/activate_idf_v6.0.1.sh"' >> /root/.bashrc

CMD ["/bin/bash"]
