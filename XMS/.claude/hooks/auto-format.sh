#!/bin/bash
# Auto-formatea archivos según su tipo y ubicación

set -e

# Leer datos del hook (JSON en stdin)
INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

if [ -z "$FILE_PATH" ]; then
    exit 0
fi

# Formatear según tipo de archivo y ubicación
format_file() {
    local file="$1"
    local formatted=false

    # PHP files en plugins Moodle
    if [[ "$file" == *.php ]] && [[ "$file" == */plugins/moodle/* ]]; then
        if command -v phpcbf &> /dev/null; then
            phpcbf --standard=PEAR "$file" 2>/dev/null || true
            formatted=true
        fi

    # PHP files en WordPress
    elif [[ "$file" == *.php ]] && [[ "$file" == */plugins/wordpress/* ]]; then
        if command -v phpcbf &> /dev/null; then
            phpcbf --standard=WordPress "$file" 2>/dev/null || true
            formatted=true
        fi

    # PHP files en Drupal
    elif [[ "$file" == *.php ]] && [[ "$file" == */plugins/drupal/* ]]; then
        if command -v phpcbf &> /dev/null; then
            phpcbf --standard=Drupal "$file" 2>/dev/null || true
            formatted=true
        fi

    # JavaScript/TypeScript
    elif [[ "$file" == *.js ]] || [[ "$file" == *.ts ]] || [[ "$file" == *.jsx ]] || [[ "$file" == *.tsx ]]; then
        if command -v prettier &> /dev/null; then
            prettier --write "$file" 2>/dev/null || true
            formatted=true
        fi

    # JSON, YAML
    elif [[ "$file" == *.json ]] || [[ "$file" == *.yml ]] || [[ "$file" == *.yaml ]]; then
        if command -v prettier &> /dev/null; then
            prettier --write "$file" 2>/dev/null || true
            formatted=true
        fi

    # Python
    elif [[ "$file" == *.py ]]; then
        if command -v black &> /dev/null; then
            black "$file" 2>/dev/null || true
            formatted=true
        fi
    fi

    if [ "$formatted" = true ]; then
        echo "[Auto-format] Formatted: $file" >&2
    fi
}

format_file "$FILE_PATH"

exit 0
