#!/bin/bash
# Setup environment for multi-CMS development
# Detecta contexto y configura variables de entorno

set -e

if [ -z "$CLAUDE_ENV_FILE" ]; then
    exit 0
fi

# Detectar CMS activo basado en directorio actual
CURRENT_DIR=$(pwd)

if [[ "$CURRENT_DIR" == *"/plugins/moodle/"* ]]; then
    echo "export CURRENT_CMS=moodle" >> "$CLAUDE_ENV_FILE"
    echo "export CMS_TYPE=lms" >> "$CLAUDE_ENV_FILE"
    echo "export CMS_LANGUAGE=php" >> "$CLAUDE_ENV_FILE"
elif [[ "$CURRENT_DIR" == *"/plugins/canvas/"* ]]; then
    echo "export CURRENT_CMS=canvas" >> "$CLAUDE_ENV_FILE"
    echo "export CMS_TYPE=lms" >> "$CLAUDE_ENV_FILE"
    echo "export CMS_LANGUAGE=javascript" >> "$CLAUDE_ENV_FILE"
elif [[ "$CURRENT_DIR" == *"/plugins/wordpress/"* ]]; then
    echo "export CURRENT_CMS=wordpress" >> "$CLAUDE_ENV_FILE"
    echo "export CMS_TYPE=cms" >> "$CLAUDE_ENV_FILE"
    echo "export CMS_LANGUAGE=php" >> "$CLAUDE_ENV_FILE"
elif [[ "$CURRENT_DIR" == *"/plugins/drupal/"* ]]; then
    echo "export CURRENT_CMS=drupal" >> "$CLAUDE_ENV_FILE"
    echo "export CMS_TYPE=cms" >> "$CLAUDE_ENV_FILE"
    echo "export CMS_LANGUAGE=php" >> "$CLAUDE_ENV_FILE"
elif [[ "$CURRENT_DIR" == *"/services/"* ]]; then
    echo "export CURRENT_CMS=services" >> "$CLAUDE_ENV_FILE"
    echo "export CMS_TYPE=service" >> "$CLAUDE_ENV_FILE"
    echo "export CMS_LANGUAGE=javascript" >> "$CLAUDE_ENV_FILE"
else
    echo "export CURRENT_CMS=base" >> "$CLAUDE_ENV_FILE"
    echo "export CMS_TYPE=multi" >> "$CLAUDE_ENV_FILE"
fi

# Cargar .env si existe
ENV_FILE="$CLAUDE_PROJECT_DIR/.env"
if [ -f "$ENV_FILE" ]; then
    while IFS='=' read -r key value; do
        # Skip comments and empty lines
        [[ "$key" =~ ^#.*$ ]] && continue
        [[ -z "$key" ]] && continue

        # Remove quotes from value
        value=$(echo "$value" | sed -e 's/^"//' -e 's/"$//' -e "s/^'//" -e "s/'$//")

        echo "export $key=\"$value\"" >> "$CLAUDE_ENV_FILE"
    done < "$ENV_FILE"
fi

# Añadir binarios locales al PATH
echo "export PATH=\"\$PATH:$CLAUDE_PROJECT_DIR/node_modules/.bin\"" >> "$CLAUDE_ENV_FILE"

exit 0
