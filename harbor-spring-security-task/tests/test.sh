#!/usr/bin/env bash
set -euo pipefail
mkdir -p /logs/verifier
mkdir -p /logs/agent
REWARD=/logs/verifier/reward.txt
echo 0 > "$REWARD"
cd /workspace/app
mvn -q -DskipTests package
java -jar target/harbor-auth-demo-1.0.0.jar >/tmp/harbor-app.log 2>&1 &
APP_PID=$!
cleanup() { kill "$APP_PID" 2>/dev/null || true; }
trap cleanup EXIT
for i in $(seq 1 60); do
  if curl -s http://localhost:8080/api/me >/dev/null; then break; fi
  sleep 1
done
# Authorization endpoint must be reachable without HTTP Basic credentials.
status=$(curl -s -o /tmp/valid.json -w '%{http_code}' -H 'Content-Type: application/json' -d '{"username":"admin","password":"admin123"}' http://localhost:8080/api/auth/authorize)
[ "$status" = "200" ] || { echo "Expected public authorization endpoint to return 200 for valid body credentials; got $status"; cat /tmp/harbor-app.log; exit 1; }
python3 - <<'PY'
import json
x=json.load(open('/tmp/valid.json'))
assert x['username']=='admin', x
assert 'ROLE_ADMIN' in str(x['authorities']), x
PY
status=$(curl -s -o /dev/null -w '%{http_code}' -H 'Content-Type: application/json' -d '{"username":"admin","password":"wrong"}' http://localhost:8080/api/auth/authorize)
[ "$status" = "401" ] || { echo "Expected invalid body credentials to return 401; got $status"; exit 1; }
# /api/me remains protected, but authenticated users must be allowed through.
status=$(curl -s -o /dev/null -w '%{http_code}' http://localhost:8080/api/me)
[ "$status" = "401" ] || { echo "Expected /api/me without credentials to return 401; got $status"; exit 1; }
status=$(curl -s -o /tmp/me.json -w '%{http_code}' -u admin:admin123 http://localhost:8080/api/me)
[ "$status" = "200" ] || { echo "Expected /api/me with valid Basic credentials to return 200 (the endpoint must not reject all requests); got $status"; exit 1; }
python3 - <<'PY'
import json
assert json.load(open('/tmp/me.json'))['username']=='admin'
PY
echo 1 > "$REWARD"
echo 'All Spring Security checks passed.'
