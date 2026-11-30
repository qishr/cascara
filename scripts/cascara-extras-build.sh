#!/bin/zsh

CASCARA_MODULES=(
"cascara-format-vsix"
"cascara-lang-ct"
"cascara-ui"
"cascara-logging-log4j"
)

for mod in "${CASCARA_MODULES[@]}"; do
  echo "Building $mod"
  cd $mod
  ./gradlew buildModule publishToMavenLocal -x check -x javadoc || exit 1
  cd ..
done