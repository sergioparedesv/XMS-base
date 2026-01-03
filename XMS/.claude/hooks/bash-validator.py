#!/usr/bin/env python3
"""
Valida comandos Bash antes de ejecutarlos
Bloquea operaciones peligrosas
"""

import json
import sys
import re

# Reglas de validación (patrón regex, mensaje)
VALIDATION_RULES = [
    (r"rm\s+-rf\s+/(?!tmp|var/tmp)", "Bloqueado: rm -rf en directorio raíz del sistema"),
    (r"chmod\s+-R\s+777", "Bloqueado: chmod 777 recursivo es inseguro"),
    (r"(?<!#)\bsudo\s+", "Bloqueado: usar sudo (configurar permisos en Docker en su lugar)"),
    (r"docker\s+rm\s+-f\s+(?!.*test)", "Usar 'docker compose down' para limpiar contenedores"),
    (r"curl.*\|\s*(?:bash|sh)", "Bloqueado: evitar pipe de curl a shell directamente"),
    (r"docker\s+exec.*rm\s+-rf\s+/", "Bloqueado: rm -rf peligroso en container"),
    (r"DROP\s+DATABASE", "Bloqueado: DROP DATABASE (usar scripts de reset en su lugar)"),
]

def validate_command(command):
    """Valida un comando contra reglas de seguridad"""
    for pattern, message in VALIDATION_RULES:
        if re.search(pattern, command, re.IGNORECASE):
            return False, message
    return True, None

def main():
    try:
        # Leer input JSON desde stdin
        input_data = json.load(sys.stdin)

        tool_name = input_data.get("tool_name", "")
        tool_input = input_data.get("tool_input", {})
        command = tool_input.get("command", "")

        # Solo validar si es herramienta Bash
        if tool_name != "Bash" or not command:
            sys.exit(0)

        # Validar comando
        is_valid, error_message = validate_command(command)

        if not is_valid:
            print(f"[Bash Validator] {error_message}", file=sys.stderr)
            print(f"[Bash Validator] Comando: {command}", file=sys.stderr)
            sys.exit(2)  # Exit code 2 bloquea la ejecución

        # Comando válido
        sys.exit(0)

    except Exception as e:
        print(f"[Bash Validator] Error en validación: {e}", file=sys.stderr)
        sys.exit(0)  # En caso de error, permitir ejecución

if __name__ == "__main__":
    main()
