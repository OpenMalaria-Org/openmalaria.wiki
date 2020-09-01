### Install the required dependencies

```
pip install dask distributed --upgrade # dask-distributed
pip install dask-jobqueue # dask-jobqueue
pip install psycopg2 # popular postgressql adapter for Python
sudo apt install postgresql postgresql-contrib # PostgresSQL
```

add the line: `export PATH=$PATH:~/.local/bin` to your `~/.bashrc` file

# Setup Postgres SQL

Create the database:
```
pg_ctl init -D <db> # <db> will is the name of the database
```

Before starting the server, edit `<db>/postgresql.conf`. Uncomment the following line and change the path to somewhere in your home. Make sure the directory exists.
```
unix_socket_directories = '/home/acavelan/run/'
```

Finally, start the database server:
```
pg_ctl start -D <db>
```
