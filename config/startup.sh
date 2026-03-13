#!/bin/bash
FIRST_RUN="${FIRST_RUN:-false}"

sed -i -e 's/^exec "$@"/#exec "$@"/g' /usr/local/bin/docker-entrypoint.sh

# execute bash script from official wordpress image
source /usr/local/bin/docker-entrypoint.sh apache2-foreground

if [ "$FIRST_RUN" = true ] ; then
    echo 'This is the first run for wordpress removing custom db file'
    [ -e /var/www/html/wp-content/db.php ] && rm /var/www/html/wp-content/db.php
else
    echo 'Not the first run, nothing to do'
fi

# execute CMD
exec "$@"