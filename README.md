# Measure a winning margin

**Athletics** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3004) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#measure-a-winning-margin)

**Which race had the closest finish?** A commentator wants to replay the closest race. The fastest winning time and the smallest winning margin answer different questions.

Picture two runners crossing a line. The gap between the first and second clock readings measures how tight the finish was.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-measure-a-winning-margin.git
cd example-measure-a-winning-margin
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | first_ms | second_ms |
| --- | --- | --- |
| Red | 12400 | 12620 |
| Gold | 11900 | 11930 |
| Blue | 12200 | 12300 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.heats` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, first_ms, second_ms
FROM unishop.heats
ORDER BY id;
```

Check the two times for Gold. Both are measured in milliseconds, which keeps tiny differences visible.

### 2. Answer the question

```sql
SELECT id, second_ms - first_ms AS margin
FROM unishop.heats
ORDER BY margin LIMIT 1;
```

Subtract first from second and sort by the gap. Gold wins our replay with a margin of thirty milliseconds.

```json
[
  {
    "id": "Gold",
    "margin": 30
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

Change the Blue finish so both times match. Where should a tie appear?

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
