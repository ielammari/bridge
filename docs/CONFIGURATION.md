# Configuration

Each value is read from an environment variable or from `.env` in the working directory; environment variables take priority. `.env.example` lists them all.

| Variable | Default | Notes |
| --- | --- | --- |
| `BRIDGE_DB_NAME` | `bridge` | Both versions and Compose |
| `BRIDGE_DB_USER` | `bridge` | |
| `BRIDGE_DB_PASSWORD` | `bridge` | |
| `BRIDGE_DB_PORT` | `5432` | The demo database |
| `BRIDGE_PROD_DB_PORT` | `5433` | The clean database |
| `BRIDGE_DB_URL` | built from the above | Any other PostgreSQL; replaces host, port and name |
| `BRIDGE_PORT` | `8080` | HTTP port |
| `BRIDGE_JWT_SECRET` | a development key | **Required by prod.** At least 32 characters |
| `BRIDGE_CV_DIR` | `./storage/cv` | `./storage/prod/cv` under prod |
| `BRIDGE_DEMO_RESET` | `false` | `true` for one start reloads the demo set |
| `BRIDGE_ADMIN_EMAIL` | | **Required by prod** while no recruiter exists |
| `BRIDGE_ADMIN_PASSWORD` | | Same; follows the password policy |
| `BRIDGE_ADMIN_FIRST_NAME` | `Admin` | |
| `BRIDGE_ADMIN_LAST_NAME` | `Bridge` | |
| `BRIDGE_GOOGLE_CLIENT_ID` | empty | Empty hides Google sign-in |

In `.env`, write values without quotes or `$`; for symbols, use `!`, `@`, `%`, `-` or `_`.
