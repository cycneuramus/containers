ARG python_version=3.13
ARG debian_version=trixie

FROM python:${python_version}-slim-${debian_version}

ARG signalbot_version=2.2.2

ARG USER=sigurd
ARG HOME_DIR=/home/$USER
ARG BOT_DIR=$HOME_DIR/bot

RUN apt-get update && apt-get install -y \
	curl \
	ffmpeg \
	libavcodec-extra

RUN adduser \
	--disabled-password \
	--uid 1000 \
	$USER

USER $USER

RUN mkdir -p $BOT_DIR
ENV PYTHONPATH=$BOT_DIR

RUN pip install --no-cache-dir \
    audioop-lts \
	pydub \
    requests \
	signalbot==${signalbot_version} \
	tinydb

WORKDIR $BOT_DIR

ENTRYPOINT ["sh", "entrypoint.sh"]
