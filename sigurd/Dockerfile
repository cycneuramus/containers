ARG python_version=3.13
ARG debian_version=trixie

FROM mwader/static-ffmpeg:7.1 AS ffmpeg

FROM python:${python_version}-slim-${debian_version}

ARG signalbot_version=2.2.2

ARG USER=sigurd
ARG HOME_DIR=/home/$USER
ARG BOT_DIR=$HOME_DIR/bot

COPY --from=ffmpeg /ffmpeg /ffprobe /usr/local/bin/

RUN adduser \
    --disabled-password \
    --uid 1000 \
    $USER

USER $USER

ENV PYTHONPATH=$BOT_DIR \
	PYTHONDONTWRITEBYTECODE=1 \
	PYTHONUNBUFFERED=1

RUN pip install --no-cache-dir \
	audioop-lts \
	pydub \
	requests \
	signalbot==${signalbot_version} \
	tinydb

WORKDIR $BOT_DIR

ENTRYPOINT ["sh", "entrypoint.sh"]
