%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Time a multi-service Compose startup
linkTitle: Compose startup
description: Measure how long it takes to restart a stopped 11-service Supabase Compose stack until it serves a known row over HTTP.
keywords: docker desktop, performance, benchmark, docker compose, supabase, postgres, startup
@y
title: Time a multi-service Compose startup
linkTitle: Compose startup
description: Measure how long it takes to restart a stopped 11-service Supabase Compose stack until it serves a known row over HTTP.
keywords: docker desktop, performance, benchmark, docker compose, supabase, postgres, startup
@z

@x
This check measures the wait when you return to a project and start its whole
local environment again. The containers are gone, but the database on disk
remains. It uses Supabase's self-hosted Compose setup, pinned to one commit,
with 11 services including PostgreSQL and a gateway.
@y
This check measures the wait when you return to a project and start its whole
local environment again. The containers are gone, but the database on disk
remains. It uses Supabase's self-hosted Compose setup, pinned to one commit,
with 11 services including PostgreSQL and a gateway.
@z

@x
The slow preparation happens before timing: downloading images, initializing the
database, writing one known row, and stopping the stack while keeping its data.
The timed part brings the stack back up and ends when an HTTP request through
the gateway returns that row. A healthy stack isn't enough. The timer runs until
the data comes back.
@y
The slow preparation happens before timing: downloading images, initializing the
database, writing one known row, and stopping the stack while keeping its data.
The timed part brings the stack back up and ends when an HTTP request through
the gateway returns that row. A healthy stack isn't enough. The timer runs until
the data comes back.
@z

@x
The result is wall-clock time on your machine. Repeat the full preparation before
every run. A second start of the same stack measures warm caches.
@y
The result is wall-clock time on your machine. Repeat the full preparation before
every run. A second start of the same stack measures warm caches.
@z

@x
For how durations are taken and how to repeat a check, see
[Performance checks](/manuals/desktop/features/vmm/performance-checks/_index.md).
@y
For how durations are taken and how to repeat a check, see
[Performance checks](/manuals/desktop/features/vmm/performance-checks/_index.md).
@z

@x
## Additional prerequisites
@y
## Additional prerequisites
@z

@x
- Docker Compose v2.24.4 or later.
- `curl` is installed.
- About 12 GB of free disk space for images.
- Port `18000` on localhost is free. The check uses its own container names and
  Compose project name, so it doesn't affect an existing Supabase stack. Stop
  anything that uses those names or that port.
@y
- Docker Compose v2.24.4 or later.
- `curl` is installed.
- About 12 GB of free disk space for images.
- Port `18000` on localhost is free. The check uses its own container names and
  Compose project name, so it doesn't affect an existing Supabase stack. Stop
  anything that uses those names or that port.
@z

@x
## Run the check
@y
## Run the check
@z

@x
1. Get the pinned Compose setup:
@y
1. Get the pinned Compose setup:
@z

@x
   ```console
   $ mkdir -p ~/perfcheck/compose-startup && cd ~/perfcheck/compose-startup
@y
   ```console
   $ mkdir -p ~/perfcheck/compose-startup && cd ~/perfcheck/compose-startup
@z

@x
   $ rm -rf fixture && mkdir fixture
   $ git init -q fixture/repo
   $ git -C fixture/repo remote add origin https://github.com/supabase/supabase.git
   $ git -C fixture/repo fetch -q --depth=1 origin 86854671e95be31e24fa0785cded0579fe692fcb
   $ git -C fixture/repo checkout -q --detach FETCH_HEAD
   ```
@y
   $ rm -rf fixture && mkdir fixture
   $ git init -q fixture/repo
   $ git -C fixture/repo remote add origin https://github.com/supabase/supabase.git
   $ git -C fixture/repo fetch -q --depth=1 origin 86854671e95be31e24fa0785cded0579fe692fcb
   $ git -C fixture/repo checkout -q --detach FETCH_HEAD
   ```
@z

@x
2. Add an override file. It renames the containers, moves the gateway to port
   18000, stops one service from publishing ports, and puts the database on a
   named volume. The `!override` marker needs Compose 2.24.4 or later.
@y
2. Add an override file. It renames the containers, moves the gateway to port
   18000, stops one service from publishing ports, and puts the database on a
   named volume. The `!override` marker needs Compose 2.24.4 or later.
@z

@x
   ```console
   $ cat > fixture/repo/docker/docker-compose.perfcheck.yml <<'EOF'
   services:
     studio:
       container_name: perfcheck-supabase-studio
     kong:
       container_name: perfcheck-supabase-kong
       ports: !override
         - "127.0.0.1:18000:8000/tcp"
     auth:
       container_name: perfcheck-supabase-auth
     rest:
       container_name: perfcheck-supabase-rest
     realtime:
       container_name: perfcheck-supabase-realtime
     storage:
       container_name: perfcheck-supabase-storage
     imgproxy:
       container_name: perfcheck-supabase-imgproxy
     meta:
       container_name: perfcheck-supabase-meta
     functions:
       container_name: perfcheck-supabase-functions
     db:
       container_name: perfcheck-supabase-db
       volumes:
         - perfcheck-db-data:/var/lib/postgresql/data
     supavisor:
       container_name: perfcheck-supabase-supavisor
       ports: !override []
   volumes:
     perfcheck-db-data:
   EOF
   ```
@y
   ```console
   $ cat > fixture/repo/docker/docker-compose.perfcheck.yml <<'EOF'
   services:
     studio:
       container_name: perfcheck-supabase-studio
     kong:
       container_name: perfcheck-supabase-kong
       ports: !override
         - "127.0.0.1:18000:8000/tcp"
     auth:
       container_name: perfcheck-supabase-auth
     rest:
       container_name: perfcheck-supabase-rest
     realtime:
       container_name: perfcheck-supabase-realtime
     storage:
       container_name: perfcheck-supabase-storage
     imgproxy:
       container_name: perfcheck-supabase-imgproxy
     meta:
       container_name: perfcheck-supabase-meta
     functions:
       container_name: perfcheck-supabase-functions
     db:
       container_name: perfcheck-supabase-db
       volumes:
         - perfcheck-db-data:/var/lib/postgresql/data
     supavisor:
       container_name: perfcheck-supabase-supavisor
       ports: !override []
   volumes:
     perfcheck-db-data:
   EOF
   ```
@z

@x
3. Write the environment file. The keys are Supabase's published demo API keys.
   They expire far in the future, so the result doesn't depend on when you run
   the check.
@y
3. Write the environment file. The keys are Supabase's published demo API keys.
   They expire far in the future, so the result doesn't depend on when you run
   the check.
@z

@x
   ```console
   $ cd fixture/repo/docker
@y
   ```console
   $ cd fixture/repo/docker
@z

@x
   $ ANON=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJyb2xlIjoiYW5vbiIsImlzcyI6InN1cGFiYXNlLWRlbW8iLCJpYXQiOjE2NDE3NjkyMDAsImV4cCI6NDEwMjQ0NDgwMH0.ls8OqwV1EwDuvR9mnGLHB6UF60bOS8KI7Eb9oPaGl9M
   $ SERVICE=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJyb2xlIjoic2VydmljZV9yb2xlIiwiaXNzIjoic3VwYWJhc2UtZGVtbyIsImlhdCI6MTY0MTc2OTIwMCwiZXhwIjo0MTAyNDQ0ODAwfQ.MoxRoj5EjPmaLLdlpy5y7JhpP5IwLMDhHodKE58usYk
@y
   $ ANON=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJyb2xlIjoiYW5vbiIsImlzcyI6InN1cGFiYXNlLWRlbW8iLCJpYXQiOjE2NDE3NjkyMDAsImV4cCI6NDEwMjQ0NDgwMH0.ls8OqwV1EwDuvR9mnGLHB6UF60bOS8KI7Eb9oPaGl9M
   $ SERVICE=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJyb2xlIjoic2VydmljZV9yb2xlIiwiaXNzIjoic3VwYWJhc2UtZGVtbyIsImlhdCI6MTY0MTc2OTIwMCwiZXhwIjo0MTAyNDQ0ODAwfQ.MoxRoj5EjPmaLLdlpy5y7JhpP5IwLMDhHodKE58usYk
@z

@x
   $ sed -e "s|^ANON_KEY=.*|ANON_KEY=$ANON|" \
         -e "s|^SERVICE_ROLE_KEY=.*|SERVICE_ROLE_KEY=$SERVICE|" \
         .env.example > .env
   ```
@y
   $ sed -e "s|^ANON_KEY=.*|ANON_KEY=$ANON|" \
         -e "s|^SERVICE_ROLE_KEY=.*|SERVICE_ROLE_KEY=$SERVICE|" \
         .env.example > .env
   ```
@z

@x
4. Define a helper for the Compose commands:
@y
4. Define a helper for the Compose commands:
@z

@x
   ```bash
   compose() {
     docker compose --project-name perfcheck-supabase --env-file .env \
       --file docker-compose.yml --file docker-compose.perfcheck.yml "$@"
   }
   ```
@y
   ```bash
   compose() {
     docker compose --project-name perfcheck-supabase --env-file .env \
       --file docker-compose.yml --file docker-compose.perfcheck.yml "$@"
   }
   ```
@z

@x
5. Remove anything left from a previous attempt, download the images, and start
   the stack once so the database initializes. This step isn't timed. It's the
   slowest step, and downloads about 12 GB the first time.
@y
5. Remove anything left from a previous attempt, download the images, and start
   the stack once so the database initializes. This step isn't timed. It's the
   slowest step, and downloads about 12 GB the first time.
@z

@x
   ```console
   $ compose down --volumes --remove-orphans
   $ compose pull
   $ compose up -d --wait --no-build
   ```
@y
   ```console
   $ compose down --volumes --remove-orphans
   $ compose pull
   $ compose up -d --wait --no-build
   ```
@z

@x
6. Write one known row into the database:
@y
6. Write one known row into the database:
@z

@x
   ```console
   $ compose exec -T db psql -v ON_ERROR_STOP=1 -U postgres -d postgres \
     -c "CREATE TABLE public.perfcheck (value text PRIMARY KEY); INSERT INTO public.perfcheck (value) VALUES ('ready'); GRANT SELECT ON public.perfcheck TO service_role; NOTIFY pgrst, 'reload schema';"
   ```
@y
   ```console
   $ compose exec -T db psql -v ON_ERROR_STOP=1 -U postgres -d postgres \
     -c "CREATE TABLE public.perfcheck (value text PRIMARY KEY); INSERT INTO public.perfcheck (value) VALUES ('ready'); GRANT SELECT ON public.perfcheck TO service_role; NOTIFY pgrst, 'reload schema';"
   ```
@z

@x
7. Confirm that you can read the row over HTTP. This step isn't timed. The first
   attempts can return a 404 while the API layer detects the new table.
@y
7. Confirm that you can read the row over HTTP. This step isn't timed. The first
   attempts can return a 404 while the API layer detects the new table.
@z

@x
   ```console
   $ attempt=0
   $ until curl -fsS --connect-timeout 1 --max-time 2 \
       -H "apikey: $SERVICE" -H "Authorization: Bearer $SERVICE" \
       'http://127.0.0.1:18000/rest/v1/perfcheck?select=value' > response.json &&
       [ "$(tr -d '\r\n' < response.json)" = '[{"value":"ready"}]' ]; do
     attempt=$((attempt + 1)); [ "$attempt" -lt 30 ] ||
       { echo "PREPARATION FAILED - clean up and start this run again"; break; }
     sleep 1
   done
   ```
@y
   ```console
   $ attempt=0
   $ until curl -fsS --connect-timeout 1 --max-time 2 \
       -H "apikey: $SERVICE" -H "Authorization: Bearer $SERVICE" \
       'http://127.0.0.1:18000/rest/v1/perfcheck?select=value' > response.json &&
       [ "$(tr -d '\r\n' < response.json)" = '[{"value":"ready"}]' ]; do
     attempt=$((attempt + 1)); [ "$attempt" -lt 30 ] ||
       { echo "PREPARATION FAILED - clean up and start this run again"; break; }
     sleep 1
   done
   ```
@z

@x
8. Stop the stack and keep its data:
@y
8. Stop the stack and keep its data:
@z

@x
   ```console
   $ compose down --remove-orphans
   ```
@y
   ```console
   $ compose down --remove-orphans
   ```
@z

@x
9. Run the timed command. It starts every service and waits until the row comes
   back.
@y
9. Run the timed command. It starts every service and waits until the row comes
   back.
@z

@x
   ```console
   $ time (
     compose up -d --wait --no-build &&
     attempt=0 &&
     until curl -fsS --connect-timeout 1 --max-time 2 \
         -H "apikey: $SERVICE" -H "Authorization: Bearer $SERVICE" \
         'http://127.0.0.1:18000/rest/v1/perfcheck?select=value' > response.json &&
         [ "$(tr -d '\r\n' < response.json)" = '[{"value":"ready"}]' ]; do
       attempt=$((attempt + 1)); [ "$attempt" -lt 30 ] || exit 1; sleep 1
     done
   )
   ```
@y
   ```console
   $ time (
     compose up -d --wait --no-build &&
     attempt=0 &&
     until curl -fsS --connect-timeout 1 --max-time 2 \
         -H "apikey: $SERVICE" -H "Authorization: Bearer $SERVICE" \
         'http://127.0.0.1:18000/rest/v1/perfcheck?select=value' > response.json &&
         [ "$(tr -d '\r\n' < response.json)" = '[{"value":"ready"}]' ]; do
       attempt=$((attempt + 1)); [ "$attempt" -lt 30 ] || exit 1; sleep 1
     done
   )
   ```
@z

@x
   Record the elapsed time.
@y
   Record the elapsed time.
@z

@x
10. Check that the run is valid. The timed block must finish without an error,
   and `response.json` must contain exactly:
@y
10. Check that the run is valid. The timed block must finish without an error,
   and `response.json` must contain exactly:
@z

@x
   ```text
   [{"value":"ready"}]
   ```
@y
   ```text
   [{"value":"ready"}]
   ```
@z

@x
11. Clean up. Do this even if the run failed. A stack left running affects every
    later measurement.
@y
11. Clean up. Do this even if the run failed. A stack left running affects every
    later measurement.
@z

@x
    ```console
    $ compose down --volumes --remove-orphans
    $ cd ../../..
    $ rm -rf fixture
    ```
@y
    ```console
    $ compose down --volumes --remove-orphans
    $ cd ../../..
    $ rm -rf fixture
    ```
@z

@x
    On Linux, the database writes root-owned files to
    `fixture/repo/docker/volumes`. If `rm -rf` can't remove them, change their
    permissions first. Run this from `fixture/repo/docker`, after the containers
    are gone:
@y
    On Linux, the database writes root-owned files to
    `fixture/repo/docker/volumes`. If `rm -rf` can't remove them, change their
    permissions first. Run this from `fixture/repo/docker`, after the containers
    are gone:
@z

@x
    ```console
    $ docker run --rm --user 0:0 --entrypoint sh \
      --volume "$PWD/volumes:/cleanup" supabase/postgres:17.6.1.136 \
      -c 'chmod -R a+rwX /cleanup'
    ```
@y
    ```console
    $ docker run --rm --user 0:0 --entrypoint sh \
      --volume "$PWD/volumes:/cleanup" supabase/postgres:17.6.1.136 \
      -c 'chmod -R a+rwX /cleanup'
    ```
@z
