### Install the required dependencies

```
conda create -n dask-om
conda install postgresql psycopg2 sqlalchemy dask distributed dask-jobqueue -c conda-forge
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
