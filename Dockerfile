FROM python:3.11-slim

WORKDIR /app

RUN apt-get update && apt-get install -y \
    git \
    curl \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir "huggingface_hub[cli,hf_transfer,hf_xet]"

ENV HF_HUB_ENABLE_HF_TRANSFER=1
ENV HF_HUB_ENABLE_HF_XET=1
ENV HF_XET_HIGH_PERFORMANCE=1

CMD sh -c "hf download $HF_MODEL_NAME"
