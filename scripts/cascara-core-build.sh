#!/bin/zsh

CASCARA_MODULES=(
"cascara-common-annotation"
"cascara-common"
"cascara-lang-json"
"cascara-lang-xml"
"cascara-lang-yaml"
"cascara-common-io"
"cascara-schema"
)

for mod in "${CASCARA_MODULES[@]}"; do
  echo "Building $mod"
  cd $mod
  ./gradlew buildModule publishToMavenLocal -x check -x javadoc || exit 1
  cd ..
done