# Environment Setup and Dependencies

For Windows, using PowerShell and IntelliJ IDEA.

## 1. Requirements

| Tool | Notes |
|---|---|
| Git | With an SSH key added to GitHub |
| JDK 21 | In IntelliJ: File > Project Structure > Project > SDK > Add SDK > Download JDK |
| Docker Desktop | Runs PostgreSQL. No separate PostgreSQL install is needed |
| IntelliJ IDEA | Any recent version |
| Postman | For testing the API |

Maven does not need to be installed. The project includes the Maven wrapper (`mvnw.cmd`).

## 2. Get the code

```powershell
git clone git@github.com:Edura13/PlayBooks.git
cd PlayBooks
```

Open the project in IntelliJ by selecting `pom.xml`, then **Open as Project**.

## 3. Set up Java

Set the project SDK to JDK 21. The terminal reads `JAVA_HOME` separately. For a JDK downloaded by IntelliJ:

```powershell
ls $env:USERPROFILE\.jdks
[Environment]::SetEnvironmentVariable("JAVA_HOME", "$env:USERPROFILE\.jdks\FOLDER-NAME", "User")
```

Replace `FOLDER-NAME` with the JDK 21 folder, then restart IntelliJ.

## 4. Run the application

1. Start Docker Desktop and wait for the engine to run.
2. Run:

```powershell
.\mvnw.cmd spring-boot:run
```

Spring Boot starts PostgreSQL from `compose.yaml` and connects to it. The app is ready when the log shows `Started PlayBooksApplication`. Press Ctrl+C to stop it.

`http://localhost:8081` returns 404 until endpoints are added.

## 5. Database

| Setting | Value |
|---|---|
| Image | `postgres:18` |
| Host and port | `127.0.0.1:5433` |
| Database | `playbooks` |
| User | `playbooks` |
| Password | `secret` (local development only) |

Data is kept in the `postgres-data` Docker volume.

To confirm the app is connected, keep it running and use a second terminal:

```powershell
docker compose exec postgres psql -U playbooks -d playbooks -c "SELECT usename, application_name, state FROM pg_stat_activity WHERE datname = 'playbooks';"
```

Rows named `PlayBooks` are the app's connections.

| Command | Effect |
|---|---|
| `docker compose up -d` | Start the database only |
| `docker compose ps` | Check its status |
| `docker compose stop` | Stop it and keep the data |
| `docker compose down -v` | Remove it and **delete all data** |

## 6. Dependencies

Versions are managed by Spring Boot 4.2.1 (see `pom.xml`).

| Dependency | Purpose |
|---|---|
| Spring Web MVC | REST endpoints |
| Spring Data JPA | Database access through entities |
| PostgreSQL Driver | Connects Java to PostgreSQL |
| Flyway (with PostgreSQL support) | Versioned database migrations |
| Validation | Checks request input |
| Docker Compose Support | Starts PostgreSQL and supplies connection details |
| DevTools | Restarts the app after a rebuild |
| Lombok | Reduces boilerplate code |
| Test starters | Testing support for JPA, Flyway, Validation and Web MVC |

Spring Security is not added yet.

To add a dependency, put its block inside `<dependencies>` in `pom.xml`, then reload the Maven project.

## 7. Configuration

`src/main/resources/application.properties`:

| Property | Purpose |
|---|---|
| `server.port=8081` | Port 8080 was taken by Apache on the original setup |
| `spring.jpa.open-in-view=false` | Keeps database queries out of response rendering |

## 8. Troubleshooting

| Problem | Fix |
|---|---|
| `Permission denied (publickey)` | Add your SSH public key to GitHub |
| `No compiler is provided in this environment` | Point `JAVA_HOME` to a JDK 21 (section 3) |
| IntelliJ sync: `Unable to create injector` | Keep the Maven wrapper on 3.9.x; 3.10 failed to import |
| `The given path's format is not supported` | Check `distributionUrl` in `.mvn/wrapper/maven-wrapper.properties` for a duplicated key or typo |
| `Cannot run program "docker"` | Install Docker Desktop, then restart IntelliJ |
| `ports are not available` | Change the left port number in `compose.yaml` |
| `Port 8080 was already in use` or same for 8081 | Stop the other program or change `server.port` |

`BUILD SUCCESS` does not mean the app started. Look for `Started PlayBooksApplication`.
