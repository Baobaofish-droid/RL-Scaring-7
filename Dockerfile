FROM node:20-bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive
WORKDIR /app

RUN apt-get update \
	&& apt-get install -y --no-install-recommends \
		ca-certificates \
		curl \
		git \
		nano \
		npm \
		openssh-server \
		patch \
		php-cli \
		php-curl \
		php-mbstring \
		php-xml \
		php-zip \
		procps \
		rsync \
		unzip \
		vim \
		wget \
		zip \
	&& rm -rf /var/lib/apt/lists/*

COPY . /app

RUN if [ -d /app/ssh_plugin ]; then chmod +x /app/ssh_plugin/*.sh && /app/ssh_plugin/install_ssh.sh; fi \
	&& git config --global user.email "rl-scaring@example.local" \
	&& git config --global user.name "RL Scaring Baseline" \
	&& git init . \
	&& git add -A \
	&& git commit -m "baseline" \
	&& git status --short

CMD ["bash"]
