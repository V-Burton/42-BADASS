FROM debian:bookworm

RUN apt update -y && apt upgrade -y

RUN apt install -y curl lsb-release busybox

RUN curl -s https://deb.frrouting.org/frr/keys.gpg | tee /usr/share/keyrings/frrouting.gpg > /dev/null && \
    FRRVER="frr-stable" && \
    echo deb '[signed-by=/usr/share/keyrings/frrouting.gpg]' https://deb.frrouting.org/frr \
        $(lsb_release -s -c) $FRRVER | tee -a /etc/apt/sources.list.d/frr.list && \
    apt update -y && apt install -y frr frr-pythontools
    
COPY ./frr/daemons /etc/frr/daemons

RUN mkdir -p /var/run/frr
RUN chown -R frr:frr /etc/frr /var/run/frr
COPY ./frr/run.sh /frr/run.sh
RUN chmod +x /frr/run.sh

RUN busybox --install

COPY ./spine/spine_frr.conf /frr/conf/spine_frr.conf
COPY ./spine/spine.sh /frr/conf/spine.sh
RUN chmod +x /frr/conf/spine.sh

CMD ["/frr/run.sh"]