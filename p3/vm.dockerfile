FROM debian:bookworm

RUN apt update -y && apt upgrade -y
RUN apt install -y busybox
RUN busybox --install

COPY ./vm/vm.sh /vm.sh
RUN chmod +x /vm.sh

CMD ["/vm.sh"]