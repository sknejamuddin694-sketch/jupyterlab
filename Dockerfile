FROM quay.io/jupyter/scipy-notebook:latest

USER root
RUN apt-get update && apt-get install -y --no-install-recommends \
    git curl wget nano vim-tiny procps htop \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

COPY --chown=1000:100 start.sh /usr/local/bin/kaalix-start
RUN chmod +x /usr/local/bin/kaalix-start

USER ${NB_UID}
WORKDIR /home/jovyan/work
ENV HOME=/home/jovyan
EXPOSE 7860

CMD ["/usr/local/bin/kaalix-start"]
