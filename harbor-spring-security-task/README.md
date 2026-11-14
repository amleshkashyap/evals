# Spring Security public authorization endpoint (Harbor task)

A deliberately small Java 17 / Spring Boot 3 task. The agent fixes a security-filter rule that accidentally requires prior authentication for the credential-submission endpoint. H2 is in-memory and an admin account is seeded at startup.

## Layout

- `task.toml`: Harbor task metadata and timeouts.
- `instruction.md`: agent-facing task statement.
- `environment/Dockerfile`: Maven + Temurin 17 + curl + Python runtime.
- `environment/app/`: starter Spring Boot application, including the intentional bug.
- `solution/solve.sh`: reference fix for Oracle validation.
- `tests/test.sh`: integration verifier; writes `1` or `0` to `/logs/verifier/reward.txt`.

## Run it

```bash
harbor tasks check ./harbor-spring-security-task
harbor tasks start-env -p ./harbor-spring-security-task
```

In the interactive environment, inspect `/workspace/app`, then run:

```bash
bash /solution/solve.sh
bash /tests/test.sh
cat /logs/verifier/reward.txt
```

Run the Oracle trial end-to-end:

```bash
harbor trials start -p ./harbor-spring-security-task --agent oracle
```

Then try an actual agent (example; choose a provider/model configured on your machine):

```bash
harbor run --path ./harbor-spring-security-task --agent <agent-name> --model <provider/model>
```

The task container builds the application with Maven, so the first build needs Maven Central access. The Harbor host needs Docker (or the environment backend you configured) and your chosen agent's credentials.

## Manual local run (outside Harbor)

Requires JDK 17 and Maven:

```bash
cd environment/app
mvn spring-boot:run
```

Try the public authorization endpoint:

```bash
curl -i -H 'Content-Type: application/json' \\
  -d '{"username":"admin","password":"admin123"}' \\
  http://localhost:8080/api/auth/authorize
```

Try the protected endpoint:

```bash
curl -i -u admin:admin123 http://localhost:8080/api/me
```
