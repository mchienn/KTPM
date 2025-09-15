FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN echo 'APT::Install-Recommends "0";\nAPT::Install-Suggests "0";' > /etc/apt/apt.conf.d/01norecommend

RUN apt-get update && apt-get install -y --no-install-recommends \
    openssh-server sudo ca-certificates curl tzdata locales \
    dbus-x11 xauth supervisor \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /var/run/sshd && \
    useradd -m -s /bin/bash chien && echo 'chien:chien' | chpasswd && adduser chien sudo

COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf

EXPOSE 22 5901
CMD ["/usr/bin/supervisord", "-n"]