[![Tests][badge]][link]

# Coffee Roulette

Coffee Roulette pairs users for coffee meetings. This repository contains the Rails 7.1 application and its SolidJS frontend; the Rust project is maintained separately at [coffee-roulette-rust](https://github.com/chrizzlekicks/coffee-roulette-rust).

## Prerequisites

- Ruby 3.2.1 and Bundler
- Node.js 18 and npm (Node 18 is used by frontend CI)
- Docker with Compose
- PostgreSQL client development libraries for the `pg` gem (for example, `libpq-dev` on Debian/Ubuntu), plus a compiler for native gems

## Setup

From the repository root, install dependencies and start PostgreSQL:

```sh
bundle install
npm ci
docker compose up -d
```

Wait for PostgreSQL to accept connections before preparing the database (repeat this check until it reports that it is accepting connections):

```sh
docker compose exec postgres pg_isready -U postgres
bin/rails db:prepare
```

Compose runs PostgreSQL 15.2 on `127.0.0.1:5434`. Rails uses `postgres` / `postgres` and databases `db_dev` and `db_test`. These credentials and the Compose trust authentication are for local development only; do not expose this database to a network. The seed file contains no sample data.

## Run locally

Start these in separate terminals:

```sh
bin/vite dev
```

```sh
bin/rails server
```

Open [http://localhost:3000](http://localhost:3000). Email delivery is not configured for real recipients; configure a mail service before relying on match or password-reset emails.

## Tests and checks

With PostgreSQL running:

```sh
bin/rails test
bundle exec rubocop
npm run lint
npm run format:check
```

For browser system tests, install Chrome and run `bin/rails test:system`.

[badge]: https://github.com/chrizzlekicks/coffee-roulette/actions/workflows/tests.yml/badge.svg?branch=main
[link]: https://github.com/chrizzlekicks/coffee-roulette/actions
