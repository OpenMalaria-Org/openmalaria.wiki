### Install

```
pip install dask distributed --upgrade
pip install dask-jobqueue
```

add the line: `export PATH=$PATH:~/.local/bin` to your `~/.bashrc` file

# Install and setup Postgres SQL
```
sudo apt install postgresql postgresql-contrib
```

Then create the database
```
pg_ctl init -D db
```

Before starting the server, edit `db/postgresql.conf`. Uncomment the following line and change the path to somewhere in your home. Make sure the directory exists.
```
unix_socket_directories = '/home/acavelan/run/'
```
