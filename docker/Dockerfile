FROM nvidia/cuda:13.3.0-cudnn-devel-ubuntu24.04

ARG UID=1000
ARG GID=1000
ARG USERNAME=user

RUN set -eux; \
    if getent group "${GID}" > /dev/null; then \
        OLD_GROUP="$(getent group "${GID}" | cut -d: -f1)"; \
        if [ "${OLD_GROUP}" != "${USERNAME}" ]; then \
            # ローカルユーザーの GID に対応した GID がある場合、group 名を上書き
            groupmod -n "${USERNAME}" "${OLD_GROUP}"; \
        fi; \
    else \
        # ローカルユーザーの GID に対応した GID がない場合新規作成
        groupadd -g "${GID}" "${USERNAME}"; \
    fi; \
    if getent passwd "${UID}" > /dev/null; then \
        OLD_USER="$(getent passwd "${UID}" | cut -d: -f1)"; \
        if [ "${OLD_USER}" != "${USERNAME}" ]; then \
            # ローカルユーザーの UID に対応した UID が既にある場合 suer 名を上書き
            usermod -l "${USERNAME}" "${OLD_USER}"; \
        fi; \
        # ホームディレクトリの設定を上書きしたユーザーに合わせて設定
        #   usermod -d "/home/${USERNAME}" -m "${USERNAME}" でもよい
        usermod -d "/home/${USERNAME}" "${USERNAME}"; \
        # 上書きしたユーザーの primary group を再設定
        usermod -g "${GID}" "${USERNAME}"; \
    else \
        useradd -u "${UID}" -g "${GID}" -s /bin/bash -m "${USERNAME}"; \
    fi; \
    # 上書きしたユーザーでホームディレクトリ作成
    mkdir -p "/home/${USERNAME}"; \
    chown -R "${UID}:${GID}" "/home/${USERNAME}"

ENV DEBIAN_FRONTEND=noninteractive
ENV PYTHONUNBUFFERED=1

RUN apt-get update && apt-get install -y \
    curl \
    git \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

USER ${USERNAME}

RUN curl -LsSf https://astral.sh/uv/install.sh | sh
ENV PATH=${PATH}:/home/${USERNAME}/.local/bin

WORKDIR /workspace
