# AGENTS.md — `bsqlc`

`bsqlc` is a pure-Blood (`0.0.29`), zero-FFI, deterministic SQL-to-Blood code generator targeting PostgreSQL, MySQL, and SQLite.

## Repository layout

- `workspace.blood` / `package.blood` — pinned to Blood `0.0.29`; depends only on `toml` (`caps: []`).
- `src/dialect.blood` — `Engine` (`Postgresql`, `Mysql`, `Sqlite`), SQL-to-Blood type mapping, identifier escaping, and string quoting.
- `src/config.blood` — strict `bsqlc.toml` parser & validator (rejects unknown keys and unsafe paths).
- `src/lexer.blood` — multi-dialect SQL tokenizer, migration Down-section stripper (`-- +tofu Down`, `-- +goose Down`, `-- migrate:down`), and statement splitter.
- `src/schema.blood` — DDL catalog (`CREATE TABLE`, `ALTER TABLE`, `DROP TABLE`, `CREATE TYPE ... AS ENUM`, `ALTER TYPE`, `CREATE VIEW`).
- `src/query.blood` — `-- name: <Name> :<cmd>` parser, CTE / `FROM` / `JOIN` nullability analyzer, projection/expression type inference, and parameter inference (`$1`, `?`, `?1`, `sqlc.arg`, `sqlc.narg`, `sqlc.slice`).
- `src/vet.blood` — static SQL reliability and dialect mismatch linter.
- `src/codegen.blood` — deterministic Blood `0.0.29` emitter (`models.gen.blood`, `<stem>.gen.blood`, `querier.gen.blood`).
- `src/manifest.blood` — `bsqlc.manifest` SHA-256 verification, atomic writes, `--prune`, and `check`.
- `src/main.blood` — CLI (`init`, `generate`, `check`, `vet`, `schema`, `version`, `help`) with `--json` output and exit codes `0`/`1`/`2`.
- `src/*_tests.blood` — unit and end-to-end test suites.
- `examples/sqlite_app/` — standalone Blood package verifying generated code compiles, lints cleanly, and executes against `sql.sqlite.Memory` and mocked `Querier` layers.

## Agent workflows

### Working on `bsqlc` itself
1. Run `blood test` for fast iteration.
2. Finish gate:
   ```sh
   blood check
   blood lint
   blood test
   blood build bsqlc.main -o target/bsqlc
   ./target/bsqlc check --config examples/sqlite_app/bsqlc.toml
   (cd examples/sqlite_app && blood check && blood lint && blood test)
   ```

### Using `bsqlc` as an LLM coding agent in an application repo
1. Inspect the resolved schema and Blood types in machine-readable JSON:
   ```sh
   bsqlc schema --json
   ```
2. After editing `.sql` migrations or queries, run static checks first:
   ```sh
   bsqlc vet --json
   ```
3. Regenerate deterministic Blood code (use `--prune` if a `.sql` query file was removed):
   ```sh
   bsqlc generate --prune --json
   ```
4. Verify zero drift in CI or before finishing:
   ```sh
   bsqlc check --json
   ```

### Exit codes
- `0` — success / up to date / zero vet errors
- `1` — `check` detected missing/drifted/stale outputs, or `vet` reported errors
- `2` — usage, config, SQL parse, or I/O error
