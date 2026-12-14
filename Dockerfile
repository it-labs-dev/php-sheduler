FROM itlabbs/php-cli-orchid

COPY ./run.sh /sheduler/run.sh
COPY ./supervisord.conf /etc/supervisord.conf

RUN apk add supervisor &&\
    chmod 755 /sheduler/run.sh

ENTRYPOINT ["/usr/bin/supervisord", "-n", "-c", "/etc/supervisord.conf"]