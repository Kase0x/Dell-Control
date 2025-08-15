#!/bin/sh

env >> /etc/environment

# Create user and set password for user and root user
echo ubuntu:${USERPASS} | chpasswd && \
    echo root:${USERPASS} | chpasswd

if [ -z "${CRON_PCSTARTUP}" ]; then
  export CRON_PCSTARTUP='0 6 * * *'
fi

if [ -z "${CRON_PCSHUTDOWN}" ]; then
  export CRON_PCSHUTDOWN='0 22 * * *'
fi

if [ -z "${CRON_STARTUP}" ]; then
  export CRON_STARTUP='0 6 * * *'
fi

if [ -z "${CRON_SHUTDOWN}" ]; then
  export CRON_SHUTDOWN='0 22 * * *'
fi

if [ -z "${CRON_FANCONTROL}" ]; then
  export CRON_FANCONTROL='*/5 * * * *'
fi

echo "PCSTARTUP: ${CRON_PCSTARTUP}"
echo "PCSHUTDOWN: ${CRON_PCSHUTDOWN}"
echo "STARTUP: ${CRON_STARTUP}"
echo "SHUTDOWN: ${CRON_SHUTDOWN}"
echo "FANCONTROL: ${CRON_FANCONTROL}"

envsubst < /scripts/app.cron.tmpl | crontab

service ssh start
# execute CMD
echo "$@"
exec "$@"
