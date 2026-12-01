# Running the app

To run Bridge on your own computer, you need:

- [**JDK 21**](https://adoptium.net/temurin/releases/?version=21), the Java development kit
- [**Docker**](https://docs.docker.com/get-started/get-docker/) with Compose, which runs the database

The build downloads everything else, including Maven and Node.

## From a terminal

```bash
git clone https://github.com/ielammari/bridge.git
cd bridge
scripts/start.sh
```

The script starts the database, then builds Bridge and serves it at <http://localhost:8080>. The first run takes a few minutes, as the build downloads what it needs, and loads the example data described below.

- On Windows, run the `.cmd` version of each script, such as `scripts\start.cmd`, and use `mvnw.cmd` wherever the documentation says `./mvnw`.
- If port 5432 is taken, set `BRIDGE_DB_PORT=5434` in `.env`, which the first run creates, and run the script again.
- To work on the interface, `scripts/dev.sh` runs the API and the Vite development server, which serves the interface at <http://localhost:5173> and shows each change on save.

## From an IDE

The repository carries run configurations for both editors below, which serve the interface from the Vite development server at <http://localhost:5173>. They run it on the Node the build downloads into `target/node`, so build once before the first run with `./mvnw package -DskipTests`.

- **IntelliJ IDEA:** open the folder as a Maven project with a JDK 21 SDK and choose `target/node/node` as the Node.js interpreter under Languages & Frameworks, then run **Bridge**, which starts the database first, then **Interface**. Interface needs the Ultimate edition; in Community, run `scripts/dev.sh` from a terminal in place of both.
- **Visual Studio Code:** with the **Extension Pack for Java** and the **Spring Boot Extension Pack**, start **Bridge** from Run and Debug, which starts the database first, then run the **Interface** task.

## Stopping and starting over

- **Stop:** stop Bridge with `Ctrl+C` or your IDE's stop button, then the database with `docker compose down`, which keeps the data.
- **Fresh example data:** `scripts/reset.sh` starts Bridge as `scripts/start.sh` does, after emptying the database and reloading the example data with today's dates.
- **From zero:** after `docker compose down`, delete the `.postgres-data` folder (the database, whose deletion needs `sudo` on Linux) and the `storage` folder (uploaded CVs).

## The example accounts

The example data is invented: 2 recruiters, 3 technical experts, 30 candidates, 24 offers and 42 applications, spread over every step of the [walk through Bridge](../README.md#a-walk-through-bridge), and every account uses the password `Bridge123!`.

| Account | Who | What it shows |
| --- | --- | --- |
| `rh@bridge.local` | Claire Moreau, recruiter | Ten offers, including two drafts and a closed one. A final interview held and waiting for its decision, an exam past its hour with nothing recorded, and a refusal followed by a new application. |
| `rh2@bridge.local` | Thomas Lefèvre, recruiter | Fourteen offers. A complete hire on a closed offer, a final interview to book, and an exam to hand to an expert. |
| `expert@bridge.local` | Yuki Nakamura, technical expert in software engineering | Exams on the two Java offers and the DevOps one, and a record of past ones. |
| `expert2@bridge.local` | Inès Garnier, technical expert in data and cloud | A DevOps exam that may be recorded before its hour. |
| `expert3@bridge.local` | Mehdi Rahmani, technical expert in front end and mobile | An exam past its hour, waiting to be recorded. |
| `manon.girard@example.com` | Candidate | No applications, to walk through applying. |
| `yanis.mercier@example.com` | Candidate | Three applications in progress: a new one, an exam waiting for its hour to be set, and an exam booked. |
| `chloe.dubois@example.com` | Candidate | A refusal, a new application to the same offer, and one at the final interview. |
| `sarah.lambert@example.com` | Candidate | Hired, with the full record behind it. |
| `paul.fontaine@example.com` | Candidate | Refused after the final interview, the assessment kept. |

The other candidates follow the same pattern, `firstname.lastname@example.com`. Dates are counted from the day the data was loaded; to refresh them, see [Stopping and starting over](#stopping-and-starting-over).
