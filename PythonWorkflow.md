### Install the required dependencies

```
pip install dask distributed --upgrade # dask-distributed
pip install dask-jobqueue # dask-jobqueue
pip install psycopg2 # popular postgressql adapter for Python
pip install sqlalchemy # popular SQL toolkit
sudo apt install postgresql postgresql-contrib # PostgresSQL
```

add the line: `export PATH=$PATH:~/.local/bin` to your `~/.bashrc` file

# Setup Postgres SQL

Create the database:
```
sudo -iu postgres
pg_ctl init -D /var/lib/postgres/data
```

Come back to the normal user (ctrl+D). Then create a default databse, use as an admin database, or just a placeholder. we always connect **to** a database, so we must create a default one before we can use it.
```
createdb default
```

Finally, start the database server:
```
pg_ctl start -D <db>
```
