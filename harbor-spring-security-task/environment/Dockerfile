FROM maven:3.9.9-eclipse-temurin-17

WORKDIR /
RUN mkdir -p logs/
RUN mkdir -p logs/agent
RUN touch logs/agent/.

WORKDIR /workspace

RUN apt-get update && \
    apt-get install -y --no-install-recommends curl python3 && \
    rm -rf /var/lib/apt/lists/*

COPY app/ /workspace/app/