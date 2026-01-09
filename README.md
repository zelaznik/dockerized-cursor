# Dockerized Cursor CLI

We're all a little bit weary about giving LLM agents access to our entire system.  This setup is designed to limit the blast radius if something goes wrong.  This is set up so that cursor-cli runs inside docker and only has access to the folder of this repo and the directory (and any subdirectories) from which you run `cursor`.  The cursor rules and histories will be saved inside the directory of THIS repository.  It also sets up the bind mounts so that from within the docker container, things like the the global ~/.cursor directory appear to be in precisely that place, even though the values are persisted from within the folder of this repository.

# Technical Setup

- Make sure you have docker installed on your machine
- If cursor-cli is on your host machine, uninstall it (or fork this repo so you can use both native cursor-cli and dockerized cursor-cli separately)
- Download this repository anywhere you want
- Run `docker compose build`
- add the `scripts` subdirectory to your $PATH
- navigate to the directory containg your project
- Run `cursor`
