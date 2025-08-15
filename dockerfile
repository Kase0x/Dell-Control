FROM ubuntu:latest

RUN apt-get update -y\
    && apt-get install -y openssh-server \
    && apt-get install -y nano \
    && apt-get install -y ipmitool \
    && apt-get install -y iproute2 \
    && apt-get install -y iputils-ping \
    && apt-get install -y wakeonlan\
    && apt-get install -y curl \
    && apt-get install -y gettext \
    && DEBIAN_FRONTEND=noninteractive apt-get -y --no-install-recommends install -y cron \
    # Remove package lists for smaller image sizes
    && rm -rf /var/lib/apt/lists/* \
    && which cron \
    && rm -rf /etc/cron.*/*

    
COPY crontab /etc/crontab
RUN chmod 0644 /etc/crontab

COPY /scripts/ipmi_fan_control.sh /scripts/ipmi_fan_control.sh
COPY /scripts/startup.sh /scripts/startup.sh
COPY /scripts/shutdown.sh /scripts/shutdown.sh
COPY /scripts/control.txt /scripts/control.txt
COPY /scripts/pcstartup.sh /scripts/pcstartup.sh
COPY /scripts/pcshutdown.sh /scripts/pcshutdown.sh
COPY /scripts/app.cron.tmpl /scripts/app.cron.tmpl

RUN chown 1000:1000 -R /scripts/
RUN chmod 0774 -R /scripts/

RUN service ssh start

# Expose the SSH port
EXPOSE 22

RUN echo ubuntu > /etc/cron.allow

COPY entrypoint.sh /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]

CMD ["cron","-f", "-L", "2"]
