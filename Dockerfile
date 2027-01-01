FROM ubuntu
WORKDIR /accknox/assessment/wisecow
RUN apt-get update && \
    apt-get install -y cowsay netcat-openbsd && \
    rm -rf /var/lib/apt/lists/*
COPY wisecow.sh .
RUN chmod +x wisecow.sh
ENV PATH="/usr/games:/usr/bin:/bin:${PATH}"
EXPOSE 4499
CMD ["./wisecow.sh"]
