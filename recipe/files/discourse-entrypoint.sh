#!/bin/sh
# ReadyStack Discourse entrypoint. When the container starts upstream's web server (bin/pitchfork, the default
# command) it first applies pending database migrations, core and bundled plugins alike, exactly as upstream's
# launcher does on every rebuild; DISCOURSE_SKIP_MIGRATE=1 skips that step (several web containers on one database).
# Any other command (bin/rails c, bin/rake ...) runs as given, without migrating.
set -e
cd /var/www/discourse
if [ "$1" = "bin/pitchfork" ] && [ "${DISCOURSE_SKIP_MIGRATE:-0}" != "1" ]; then
  echo "discourse: applying database migrations"
  bin/rake db:migrate
fi
exec "$@"
