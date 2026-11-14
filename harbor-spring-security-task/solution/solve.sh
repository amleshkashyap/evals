#!/usr/bin/env bash
set -euo pipefail
APP=/workspace/app/src/main/java/com/example/harbor
cp /solution/SecurityConfig.java "$APP/config/SecurityConfig.java"
cp /solution/AuthController.java "$APP/controller/AuthController.java"