# PLAN MAESTRO - Proyecto XMS Base
## Multi-CMS/LMS Development Platform con Claude Code & Docker

**Versión:** 1.0.0
**Fecha:** 2026-01-03
**Propósito:** Plataforma de desarrollo para plugins y templates de múltiples sistemas CMS/LMS usando Docker con hot reload y mejores prácticas de Claude Code

---

## TABLA DE CONTENIDOS

1. [Visión General del Proyecto](#1-visión-general-del-proyecto)
2. [Arquitectura y Estructura de Directorios](#2-arquitectura-y-estructura-de-directorios)
3. [Configuración Docker con Hot Reload](#3-configuración-docker-con-hot-reload)
4. [Convenciones de Documentación](#4-convenciones-de-documentación)
5. [Integración con Claude Code](#5-integración-con-claude-code)
6. [Desarrollo de Plugins por Sistema](#6-desarrollo-de-plugins-por-sistema)
7. [Plan de Implementación por Fases](#7-plan-de-implementación-por-fases)
8. [Referencias y Recursos](#8-referencias-y-recursos)

---

## 1. VISIÓN GENERAL DEL PROYECTO

### 1.1 Objetivo Principal

Crear una plataforma de desarrollo unificada para trabajar simultáneamente con múltiples sistemas de gestión de aprendizaje (LMS) y contenido (CMS), facilitando:

- **Desarrollo de plugins** respetando convenciones nativas de cada sistema
- **Creación de templates** personalizados
- **Servicios compartidos** (autenticación, sincronización, logging)
- **Entorno Docker** con hot reload para desarrollo ágil
- **Documentación inteligente** optimizada para Claude Code

### 1.2 Sistemas Objetivo (Fase Inicial)

| Sistema | Tipo | Lenguaje Principal | Versión Target |
|---------|------|-------------------|----------------|
| **Moodle** | LMS | PHP 8.1+ | 4.3+ |
| **Canvas LMS** | LMS | Ruby/JavaScript | Latest |
| **WordPress** | CMS | PHP 8.0+ | 6.4+ |
| **Drupal** | CMS | PHP 8.1+ | 10.x |

### 1.3 Stack Tecnológico

```yaml
Contenedores:
  - Docker Engine 24+
  - Docker Compose 2.22+ (con watch mode GA)

Lenguajes:
  - PHP 8.1+ (Moodle, WordPress, Drupal)
  - Ruby 3.x (Canvas LMS)
  - JavaScript/TypeScript (Frontend, Canvas)
  - Python 3.9+ (Scripts, servicios)

Bases de Datos:
  - PostgreSQL 15+ (principal)
  - MySQL 8.0+ (compatibilidad CMS)
  - Redis 7+ (cache)

Herramientas:
  - Claude Code (AI development assistant)
  - Git (control de versiones)
  - PHPUnit, Jest, Pytest (testing)
  - Prettier, ESLint, PHP_CodeSniffer (linting)
```

---

## 2. ARQUITECTURA Y ESTRUCTURA DE DIRECTORIOS

### 2.1 Estructura Completa del Proyecto

```
XMS-base/
├── .claude/                              # Configuración Claude Code
│   ├── CLAUDE.md                         # Memoria principal del proyecto
│   ├── settings.json                     # Configuración de hooks y preferencias
│   ├── rules/                            # Reglas modulares por contexto
│   │   ├── general.md                    # Convenciones generales
│   │   ├── docker.md                     # Estándares Docker
│   │   ├── api.md                        # Convenciones API REST
│   │   ├── security.md                   # Reglas de seguridad
│   │   └── plugins/                      # Reglas específicas por CMS
│   │       ├── moodle.md                 # Convenciones Moodle
│   │       ├── canvas.md                 # Convenciones Canvas
│   │       ├── wordpress.md              # Convenciones WordPress
│   │       └── drupal.md                 # Convenciones Drupal
│   ├── hooks/                            # Scripts para hooks de Claude Code
│   │   ├── setup-env.sh                  # Hook SessionStart
│   │   ├── auto-format.sh                # Hook PostToolUse (formateo)
│   │   ├── bash-validator.py             # Hook PreToolUse (validación)
│   │   └── test-runner.sh                # Hook para ejecutar tests
│   └── skills/                           # Skills personalizados
│       ├── plugin-generator/             # Generar scaffold de plugin
│       │   └── SKILL.md
│       ├── docker-init/                  # Inicializar CMS en Docker
│       │   └── SKILL.md
│       └── api-docs-gen/                 # Generar docs de API
│           └── SKILL.md
│
├── docker/                               # Configuraciones Docker
│   ├── docker-compose.yml                # Orquestación principal
│   ├── docker-compose.dev.yml            # Override para desarrollo
│   ├── .env.example                      # Template de variables
│   ├── nginx/                            # Reverse proxy
│   │   ├── Dockerfile
│   │   └── nginx.conf
│   ├── moodle/                           # Configuración Moodle
│   │   ├── Dockerfile
│   │   ├── config.php.template
│   │   └── php.ini
│   ├── canvas/                           # Configuración Canvas
│   │   ├── Dockerfile
│   │   └── database.yml.template
│   ├── wordpress/                        # Configuración WordPress
│   │   ├── Dockerfile
│   │   └── wp-config.php.template
│   ├── drupal/                           # Configuración Drupal
│   │   ├── Dockerfile
│   │   └── settings.php.template
│   └── postgres/                         # Base de datos
│       ├── Dockerfile
│       └── init-scripts/
│           └── 01-create-databases.sql
│
├── plugins/                              # Plugins por sistema CMS/LMS
│   ├── moodle/                           # Plugins Moodle
│   │   ├── .claude/                      # Contexto específico Moodle
│   │   │   └── CLAUDE.md
│   │   ├── README.md                     # Overview de plugins Moodle
│   │   └── xms_<plugin_name>/            # Estructura plugin Moodle
│   │       ├── .claude/
│   │       │   └── CLAUDE.md             # Contexto del plugin
│   │       ├── version.php
│   │       ├── lib.php
│   │       ├── db/
│   │       ├── classes/
│   │       ├── tests/
│   │       ├── lang/en/
│   │       ├── README.md
│   │       ├── INSTALLATION.md
│   │       └── API.md
│   │
│   ├── canvas/                           # Plugins/LTI Canvas
│   │   ├── .claude/
│   │   │   └── CLAUDE.md
│   │   ├── README.md
│   │   └── xms-<plugin-name>/
│   │       ├── package.json
│   │       ├── src/
│   │       ├── tests/
│   │       ├── config/
│   │       ├── README.md
│   │       └── API.md
│   │
│   ├── wordpress/                        # Plugins WordPress
│   │   ├── .claude/
│   │   │   └── CLAUDE.md
│   │   ├── README.md
│   │   └── xms-<plugin-name>/
│   │       ├── xms-plugin-name.php       # Main plugin file
│   │       ├── includes/
│   │       ├── admin/
│   │       ├── public/
│   │       ├── tests/
│   │       ├── README.md
│   │       └── readme.txt                # WordPress.org format
│   │
│   └── drupal/                           # Módulos Drupal
│       ├── .claude/
│       │   └── CLAUDE.md
│       ├── README.md
│       └── xms_<module_name>/
│           ├── xms_module_name.info.yml
│           ├── src/
│           ├── tests/
│           ├── config/
│           └── README.md
│
├── services/                             # Servicios compartidos
│   ├── authentication/                   # Servicio de autenticación
│   │   ├── .claude/
│   │   │   └── CLAUDE.md
│   │   ├── src/
│   │   ├── tests/
│   │   ├── config/
│   │   ├── package.json
│   │   └── README.md
│   │
│   ├── sync/                             # Sincronización entre sistemas
│   │   ├── .claude/
│   │   │   └── CLAUDE.md
│   │   ├── src/
│   │   ├── tests/
│   │   └── README.md
│   │
│   ├── logging/                          # Sistema de logging centralizado
│   │   ├── src/
│   │   ├── tests/
│   │   └── README.md
│   │
│   └── api-gateway/                      # Gateway unificado
│       ├── src/
│       ├── routes/
│       ├── middleware/
│       ├── tests/
│       └── README.md
│
├── themes/                               # Themes/Templates
│   ├── moodle/
│   ├── canvas/
│   ├── wordpress/
│   └── drupal/
│
├── scripts/                              # Scripts de utilidad
│   ├── setup/
│   │   ├── init-project.sh
│   │   └── setup-cms.sh
│   ├── deploy/
│   │   └── deploy-plugin.sh
│   └── utils/
│       ├── backup-db.sh
│       └── reset-env.sh
│
├── tests/                                # Tests de integración global
│   ├── integration/
│   ├── e2e/
│   └── fixtures/
│
├── docs/                                 # Documentación general
│   ├── architecture/
│   │   ├── ARCHITECTURE.md
│   │   └── DECISIONS.md                  # ADRs (Architecture Decision Records)
│   ├── guides/
│   │   ├── QUICK_START.md
│   │   ├── DOCKER_GUIDE.md
│   │   └── PLUGIN_DEVELOPMENT.md
│   ├── api/
│   │   └── API_REFERENCE.md
│   └── troubleshooting/
│       └── COMMON_ISSUES.md
│
├── .gitignore
├── .env.example
├── docker-compose.yml                    # Symlink a docker/docker-compose.yml
├── package.json                          # Scripts npm globales
├── README.md                             # Entrada principal del proyecto
├── CONTRIBUTING.md                       # Guía de contribución
├── LICENSE
└── CHANGELOG.md
```

### 2.2 Principios de Organización

#### A. Separación por Responsabilidad

- **`/plugins/`**: Código específico de cada CMS, respetando sus convenciones
- **`/services/`**: Lógica compartida, agnóstica al CMS
- **`/docker/`**: Infraestructura como código
- **`/.claude/`**: Inteligencia artificial y automatización

#### B. Documentación Jerárquica

- **Global**: `README.md`, `CONTRIBUTING.md` en raíz
- **Por subsistema**: `README.md` en `/plugins/<cms>/`
- **Por componente**: `README.md`, `API.md`, `INSTALLATION.md` en cada plugin

#### C. Configuración Contextual de Claude Code

- **Global**: `.claude/CLAUDE.md` (visión general del proyecto)
- **Por CMS**: `.claude/rules/plugins/<cms>.md` (convenciones específicas)
- **Por plugin**: `plugins/<cms>/<plugin>/.claude/CLAUDE.md` (contexto local)

---

## 3. CONFIGURACIÓN DOCKER CON HOT RELOAD

### 3.1 Docker Compose Watch Mode (GA desde 2.22.0)

Docker Compose Watch proporciona hot reload sin comprometer la portabilidad de containers. Está diseñado para reemplazar bind mounts en desarrollo.

#### Estrategias de Watch

| Acción | Cuándo Usar | Comportamiento |
|--------|-------------|----------------|
| **sync** | Archivos de código fuente (JS, PHP) | Sincroniza cambios sin reiniciar container |
| **sync+restart** | Archivos de configuración | Sincroniza y reinicia proceso principal |
| **rebuild** | Dockerfile o dependencias | Reconstruye imagen y reemplaza container |

### 3.2 docker-compose.yml Principal

```yaml
version: '3.8'

services:
  # Nginx como reverse proxy
  nginx:
    build: ./docker/nginx
    ports:
      - "80:80"
      - "443:443"
    depends_on:
      - moodle
      - canvas
      - wordpress
      - drupal
    volumes:
      - ./docker/nginx/nginx.conf:/etc/nginx/nginx.conf:ro
    networks:
      - xms-network
    restart: unless-stopped

  # PostgreSQL para todos los sistemas
  postgres:
    build: ./docker/postgres
    environment:
      POSTGRES_USER: ${DB_USER:-xms_admin}
      POSTGRES_PASSWORD: ${DB_PASSWORD}
      POSTGRES_MULTIPLE_DATABASES: moodle_db,canvas_db,wordpress_db,drupal_db
    volumes:
      - postgres-data:/var/lib/postgresql/data
      - ./docker/postgres/init-scripts:/docker-entrypoint-initdb.d:ro
    networks:
      - xms-network
    ports:
      - "5432:5432"
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U ${DB_USER:-xms_admin}"]
      interval: 10s
      timeout: 5s
      retries: 5

  # Redis para cache compartido
  redis:
    image: redis:7-alpine
    volumes:
      - redis-data:/data
    networks:
      - xms-network
    ports:
      - "6379:6379"
    healthcheck:
      test: ["CMD", "redis-cli", "ping"]
      interval: 10s
      timeout: 3s
      retries: 3

  # Moodle LMS
  moodle:
    build:
      context: ./docker/moodle
      dockerfile: Dockerfile
    environment:
      MOODLE_DATABASE_TYPE: pgsql
      MOODLE_DATABASE_HOST: postgres
      MOODLE_DATABASE_NAME: moodle_db
      MOODLE_DATABASE_USER: ${DB_USER:-xms_admin}
      MOODLE_DATABASE_PASSWORD: ${DB_PASSWORD}
      MOODLE_SITE_URL: http://moodle.local
    volumes:
      # Datos persistentes
      - moodle-data:/var/www/html/moodledata
      # Hot reload para plugins en desarrollo
      - ./plugins/moodle:/var/www/html/local:cached
    networks:
      - xms-network
    depends_on:
      postgres:
        condition: service_healthy
      redis:
        condition: service_healthy
    develop:
      watch:
        # Sync para archivos PHP - hot reload
        - action: sync
          path: ./plugins/moodle
          target: /var/www/html/local
          ignore:
            - vendor/
            - node_modules/
            - .git/
        # Sync+restart para archivos de configuración
        - action: sync+restart
          path: ./docker/moodle/config.php
          target: /var/www/html/config.php
        # Rebuild si cambia Dockerfile o composer.json
        - action: rebuild
          path: ./docker/moodle/Dockerfile

  # Canvas LMS
  canvas:
    build:
      context: ./docker/canvas
      dockerfile: Dockerfile
    environment:
      CANVAS_DATABASE_HOST: postgres
      CANVAS_DATABASE_NAME: canvas_db
      CANVAS_DATABASE_USER: ${DB_USER:-xms_admin}
      CANVAS_DATABASE_PASSWORD: ${DB_PASSWORD}
      CANVAS_REDIS_URL: redis://redis:6379
    volumes:
      - canvas-data:/var/canvas
      - ./plugins/canvas:/var/canvas/plugins:cached
    networks:
      - xms-network
    depends_on:
      postgres:
        condition: service_healthy
      redis:
        condition: service_healthy
    develop:
      watch:
        - action: sync
          path: ./plugins/canvas
          target: /var/canvas/plugins
          ignore:
            - node_modules/
            - dist/
            - .git/
        - action: sync+restart
          path: ./docker/canvas/database.yml
          target: /var/canvas/config/database.yml

  # WordPress CMS
  wordpress:
    build:
      context: ./docker/wordpress
      dockerfile: Dockerfile
    environment:
      WORDPRESS_DB_HOST: postgres:5432
      WORDPRESS_DB_NAME: wordpress_db
      WORDPRESS_DB_USER: ${DB_USER:-xms_admin}
      WORDPRESS_DB_PASSWORD: ${DB_PASSWORD}
    volumes:
      - wordpress-data:/var/www/html
      - ./plugins/wordpress:/var/www/html/wp-content/plugins/xms:cached
      - ./themes/wordpress:/var/www/html/wp-content/themes/xms:cached
    networks:
      - xms-network
    depends_on:
      postgres:
        condition: service_healthy
    develop:
      watch:
        - action: sync
          path: ./plugins/wordpress
          target: /var/www/html/wp-content/plugins/xms
          ignore:
            - vendor/
            - node_modules/
        - action: sync
          path: ./themes/wordpress
          target: /var/www/html/wp-content/themes/xms

  # Drupal CMS
  drupal:
    build:
      context: ./docker/drupal
      dockerfile: Dockerfile
    environment:
      DRUPAL_DATABASE_HOST: postgres
      DRUPAL_DATABASE_PORT: 5432
      DRUPAL_DATABASE_NAME: drupal_db
      DRUPAL_DATABASE_USER: ${DB_USER:-xms_admin}
      DRUPAL_DATABASE_PASSWORD: ${DB_PASSWORD}
    volumes:
      - drupal-data:/var/www/html
      - ./plugins/drupal:/var/www/html/modules/custom/xms:cached
      - ./themes/drupal:/var/www/html/themes/custom/xms:cached
    networks:
      - xms-network
    depends_on:
      postgres:
        condition: service_healthy
    develop:
      watch:
        - action: sync
          path: ./plugins/drupal
          target: /var/www/html/modules/custom/xms
        - action: sync
          path: ./themes/drupal
          target: /var/www/html/themes/custom/xms

  # API Gateway (servicio compartido)
  api-gateway:
    build:
      context: ./services/api-gateway
      dockerfile: Dockerfile
    environment:
      NODE_ENV: development
      POSTGRES_URL: postgresql://${DB_USER:-xms_admin}:${DB_PASSWORD}@postgres:5432/xms_gateway
      REDIS_URL: redis://redis:6379
    volumes:
      - ./services/api-gateway/src:/app/src:cached
    networks:
      - xms-network
    ports:
      - "3000:3000"
    depends_on:
      postgres:
        condition: service_healthy
      redis:
        condition: service_healthy
    develop:
      watch:
        - action: sync
          path: ./services/api-gateway/src
          target: /app/src
          ignore:
            - node_modules/
            - dist/
        - action: sync+restart
          path: ./services/api-gateway/package.json
          target: /app/package.json

networks:
  xms-network:
    driver: bridge
    ipam:
      config:
        - subnet: 172.28.0.0/16

volumes:
  postgres-data:
  redis-data:
  moodle-data:
  canvas-data:
  wordpress-data:
  drupal-data:
```

### 3.3 docker-compose.dev.yml (Override para Desarrollo)

```yaml
version: '3.8'

# Override para desarrollo con herramientas adicionales
services:
  moodle:
    environment:
      MOODLE_DEBUG: 1
      MOODLE_DEBUG_DISPLAY: 1
    ports:
      - "9000:9000"  # XDebug

  canvas:
    environment:
      RAILS_ENV: development
      RACK_ENV: development
    ports:
      - "3001:3001"  # Debugger

  wordpress:
    environment:
      WP_DEBUG: 1
      WP_DEBUG_LOG: 1
      WP_DEBUG_DISPLAY: 1

  drupal:
    environment:
      DRUPAL_DEBUG: 1

  # Herramienta de administración de BD
  adminer:
    image: adminer:latest
    ports:
      - "8080:8080"
    networks:
      - xms-network
    depends_on:
      - postgres

  # Monitoreo de contenedores
  portainer:
    image: portainer/portainer-ce:latest
    ports:
      - "9443:9443"
    volumes:
      - /var/run/docker.sock:/var/run/docker.sock
      - portainer-data:/data
    networks:
      - xms-network

volumes:
  portainer-data:
```

### 3.4 Comandos Docker Watch

```bash
# Iniciar todos los servicios con hot reload
docker compose watch

# Iniciar solo servicios específicos con watch
docker compose watch moodle api-gateway

# Ver logs en tiempo real
docker compose watch --no-up && docker compose logs -f

# Detener watch pero mantener containers
# Ctrl+C (watch se detiene, containers siguen corriendo)

# Detener todo
docker compose down
```

### 3.5 Dockerfile Base para Moodle (con Hot Reload)

```dockerfile
FROM php:8.1-apache

# Instalar extensiones PHP requeridas por Moodle
RUN apt-get update && apt-get install -y \
    libpng-dev \
    libjpeg-dev \
    libpq-dev \
    libxml2-dev \
    libzip-dev \
    libicu-dev \
    git \
    unzip \
    && docker-php-ext-configure gd --with-jpeg \
    && docker-php-ext-install -j$(nproc) \
        gd \
        pgsql \
        pdo_pgsql \
        zip \
        intl \
        soap \
        opcache \
        exif \
    && rm -rf /var/lib/apt/lists/*

# Instalar Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Configuración PHP para desarrollo
RUN { \
    echo 'display_errors = On'; \
    echo 'error_reporting = E_ALL'; \
    echo 'max_execution_time = 300'; \
    echo 'max_input_vars = 5000'; \
    echo 'post_max_size = 100M'; \
    echo 'upload_max_filesize = 100M'; \
    echo 'memory_limit = 256M'; \
    echo 'opcache.enable = 1'; \
    echo 'opcache.revalidate_freq = 0'; \
} > /usr/local/etc/php/conf.d/moodle.ini

# Instalar XDebug para debugging
RUN pecl install xdebug-3.2.0 \
    && docker-php-ext-enable xdebug \
    && echo "xdebug.mode=debug" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini \
    && echo "xdebug.client_host=host.docker.internal" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini \
    && echo "xdebug.start_with_request=yes" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini

# Clonar Moodle (versión específica)
WORKDIR /var/www/html
RUN git clone --depth 1 --branch MOODLE_403_STABLE https://github.com/moodle/moodle.git . \
    && chown -R www-data:www-data /var/www/html

# Crear directorio para plugins locales (sincronizado con watch)
RUN mkdir -p /var/www/html/local && chown -R www-data:www-data /var/www/html/local

# Crear directorio de datos de Moodle
RUN mkdir -p /var/www/html/moodledata \
    && chown -R www-data:www-data /var/www/html/moodledata

# Habilitar mod_rewrite de Apache
RUN a2enmod rewrite

# Copiar template de configuración (se genera en runtime)
COPY config.php.template /tmp/config.php.template

# Script de entrada que genera config.php dinámicamente
COPY docker-entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

EXPOSE 80

ENTRYPOINT ["docker-entrypoint.sh"]
CMD ["apache2-foreground"]
```

### 3.6 Script de Entrada para Generación de Config

```bash
#!/bin/bash
# docker/moodle/docker-entrypoint.sh

set -e

# Generar config.php desde template si no existe
if [ ! -f /var/www/html/config.php ]; then
    echo "Generando config.php desde template..."
    envsubst < /tmp/config.php.template > /var/www/html/config.php
    chown www-data:www-data /var/www/html/config.php
fi

# Esperar a que PostgreSQL esté listo
echo "Esperando PostgreSQL..."
until pg_isready -h "${MOODLE_DATABASE_HOST}" -p 5432 -U "${MOODLE_DATABASE_USER}"; do
    sleep 2
done

echo "PostgreSQL disponible, iniciando Moodle..."

# Ejecutar instalación de Moodle si la BD está vacía
if ! PGPASSWORD="${MOODLE_DATABASE_PASSWORD}" psql -h "${MOODLE_DATABASE_HOST}" -U "${MOODLE_DATABASE_USER}" -d "${MOODLE_DATABASE_NAME}" -c '\dt' | grep -q mdl_; then
    echo "Instalando Moodle..."
    php admin/cli/install_database.php \
        --agree-license \
        --adminuser=admin \
        --adminpass="${MOODLE_ADMIN_PASSWORD:-Admin123!}" \
        --adminemail=admin@example.com \
        --fullname="XMS Moodle Development" \
        --shortname="xms-moodle"
fi

# Purgar cache en cada inicio (útil para desarrollo)
echo "Purgando cache de Moodle..."
php admin/cli/purge_caches.php || true

# Ejecutar el comando original de Docker (Apache)
exec "$@"
```

---

## 4. CONVENCIONES DE DOCUMENTACIÓN

### 4.1 Jerarquía de Documentación

#### Nivel 1: Proyecto (Raíz)

**README.md** - Entrada principal
```markdown
# XMS Base - Multi-CMS/LMS Development Platform

Plataforma unificada para desarrollo de plugins y themes para múltiples sistemas CMS/LMS.

## Sistemas Soportados
- Moodle 4.3+
- Canvas LMS
- WordPress 6.4+
- Drupal 10.x

## Quick Start
```bash
# Clonar proyecto
git clone <repo-url>
cd XMS-base

# Configurar entorno
cp .env.example .env
# Editar .env con tus credenciales

# Iniciar todos los sistemas con hot reload
docker compose watch
```

## Estructura del Proyecto
- `/plugins/` - Plugins por CMS
- `/services/` - Servicios compartidos
- `/docker/` - Configuraciones Docker
- `/docs/` - Documentación completa

## Documentación
- [Guía de Inicio Rápido](docs/guides/QUICK_START.md)
- [Desarrollo de Plugins](docs/guides/PLUGIN_DEVELOPMENT.md)
- [Arquitectura](docs/architecture/ARCHITECTURE.md)
- [API Reference](docs/api/API_REFERENCE.md)

## Desarrollo con Claude Code
Este proyecto está optimizado para Claude Code:
- Ver `.claude/CLAUDE.md` para contexto del proyecto
- Reglas específicas en `.claude/rules/`
- Skills disponibles: `/plugin-generator`, `/docker-init`

## Contributing
Ver [CONTRIBUTING.md](CONTRIBUTING.md) para guías de contribución.

## License
[License]
```

**CONTRIBUTING.md** - Guía de contribución
```markdown
# Contributing to XMS Base

## Convenciones de Código

### Por Lenguaje
- **PHP**: Sigue estándar del CMS objetivo (PEAR para Moodle, WordPress Coding Standards, etc.)
- **JavaScript**: Prettier + ESLint (configuración en `.eslintrc.js`)
- **Python**: PEP 8 (validado con flake8)

### Por CMS
Cada CMS tiene convenciones específicas documentadas en:
- `.claude/rules/plugins/moodle.md`
- `.claude/rules/plugins/canvas.md`
- `.claude/rules/plugins/wordpress.md`
- `.claude/rules/plugins/drupal.md`

## Workflow de Desarrollo

1. **Crear branch**
   ```bash
   git checkout -b feature/cms-feature-name
   ```

2. **Desarrollar con hot reload**
   ```bash
   docker compose watch <cms-service>
   ```

3. **Tests**
   ```bash
   npm run test -- plugins/<cms>/<plugin>
   ```

4. **Linting y formato**
   ```bash
   npm run lint:fix
   ```

5. **Commit** (formato Conventional Commits)
   ```
   feat(moodle-sync): add user sync endpoint

   - Implementa POST /api/v1/users/sync
   - Agrega tests de integración
   - Documenta en API.md

   Closes #123
   ```

6. **Push y PR**
   ```bash
   git push origin feature/cms-feature-name
   # Crear PR en GitHub
   ```

## Estándares de Testing
- **Cobertura mínima**: 70%
- **Features nuevos**: 80%
- **Rutas críticas**: 90%

## Documentación Requerida
Para cada plugin nuevo:
- [ ] README.md con overview
- [ ] INSTALLATION.md con pasos de instalación
- [ ] API.md con documentación de endpoints (si tiene API)
- [ ] Tests con ≥70% coverage
- [ ] Actualizar `.claude/rules/` si introduce nuevas convenciones

## Revisión de Seguridad
Antes de crear PR:
```bash
# Usando Claude Code
/security-review

# Checklist manual:
- [ ] Sin credenciales hardcodeadas
- [ ] Variables sensibles en .env
- [ ] Autenticación en endpoints protegidos
- [ ] Consultas SQL parametrizadas
- [ ] Sanitización de inputs
```

## Preguntas?
Abre un issue en GitHub con la etiqueta `question`.
```

#### Nivel 2: Por Subsistema (plugins/<cms>/)

**plugins/moodle/README.md**
```markdown
# Moodle Plugins - XMS Base

Plugins desarrollados para Moodle 4.3+ siguiendo convenciones oficiales de Moodle.

## Plugins Disponibles

| Plugin | Tipo | Descripción | Estado |
|--------|------|-------------|--------|
| xms_sync | local | Sincronización con API central | Activo |
| xms_auth | auth | Autenticación externa | En desarrollo |

## Convenciones de Moodle

- **Naming**: `xms_<plugin_name>`
- **Ubicación**: `/local/` para plugins generales
- **Estándar**: [Moodle Coding Style](https://moodledev.io/general/development/policies/codingstyle)
- **Testing**: PHPUnit con framework de Moodle

## Desarrollo Rápido

```bash
# Generar scaffold de plugin con Claude Code
/plugin-generator moodle xms_myplugin

# Iniciar Moodle con hot reload
docker compose watch moodle

# Ejecutar tests
docker compose exec moodle php vendor/bin/phpunit local/xms_myplugin/tests/
```

## Estructura de Plugin Estándar

```
xms_<plugin>/
├── version.php          # Versión y metadatos
├── lib.php              # Funciones principales
├── db/
│   ├── install.xml      # Schema de BD
│   ├── upgrade.php      # Scripts de migración
│   └── events.xml       # Event handlers
├── classes/
│   ├── api/             # Lógica de API
│   ├── task/            # Scheduled tasks
│   └── event/           # Event classes
├── tests/               # PHPUnit tests
├── lang/en/             # Strings de idioma
├── README.md            # Documentación del plugin
└── API.md               # API reference (si aplica)
```

## Referencias
- [Documentación oficial de desarrollo Moodle](https://moodledev.io)
- [Reglas de Claude Code para Moodle](.claude/rules/plugins/moodle.md)
```

#### Nivel 3: Por Plugin (plugins/<cms>/<plugin>/)

**plugins/moodle/xms_sync/README.md**
```markdown
# XMS Sync Plugin (Moodle)

Plugin de sincronización bidireccional entre Moodle y el API Gateway central.

## Features

- Sincronización de usuarios
- Sincronización de cursos
- Event-driven updates
- Conflict resolution automático
- Logging centralizado

## Instalación

Ver [INSTALLATION.md](INSTALLATION.md) para pasos detallados.

### Quick Install

1. Copiar plugin a Moodle:
   ```bash
   # Con Docker watch, cambios se sincronizan automáticamente
   # Solo asegúrate de que docker compose watch esté corriendo
   ```

2. Acceder a Moodle:
   ```
   http://moodle.local/admin/index.php
   ```

3. Seguir wizard de instalación del plugin

## Configuración

### Settings en Moodle Admin

| Setting | Descripción | Default |
|---------|-------------|---------|
| `xms_sync/api_url` | URL del API Gateway | http://api-gateway:3000 |
| `xms_sync/api_key` | API key para autenticación | (vacío) |
| `xms_sync/sync_interval` | Intervalo de sync en minutos | 15 |
| `xms_sync/conflict_strategy` | Estrategia de resolución de conflictos | latest_wins |

### Variables de Entorno

```bash
# En .env
XMS_SYNC_API_URL=http://api-gateway:3000
XMS_SYNC_API_KEY=your-api-key-here
```

## API

Ver [API.md](API.md) para documentación completa de endpoints.

### Ejemplo: Sincronizar Usuario

```php
<?php
require_once(__DIR__ . '/../../config.php');
require_once($CFG->dirroot . '/local/xms_sync/lib.php');

$user_data = [
    'username' => 'johndoe',
    'email' => 'john@example.com',
    'firstname' => 'John',
    'lastname' => 'Doe'
];

$result = xms_sync_user($user_data);
if ($result['success']) {
    echo "Usuario sincronizado: ID {$result['user_id']}";
} else {
    echo "Error: {$result['error']}";
}
```

## Testing

```bash
# Ejecutar todos los tests del plugin
docker compose exec moodle php vendor/bin/phpunit local/xms_sync/tests/

# Con coverage
docker compose exec moodle php vendor/bin/phpunit --coverage-html coverage/ local/xms_sync/tests/

# Test específico
docker compose exec moodle php vendor/bin/phpunit local/xms_sync/tests/api_test.php
```

## Troubleshooting

### Error: "API Gateway no responde"

**Causa**: API Gateway no está corriendo o no es accesible desde el container de Moodle.

**Solución**:
```bash
# Verificar que API Gateway esté corriendo
docker compose ps api-gateway

# Verificar conectividad desde Moodle
docker compose exec moodle ping api-gateway

# Revisar logs
docker compose logs api-gateway
```

### Error: "Conflicto de sincronización"

**Causa**: Datos modificados simultáneamente en Moodle y sistema externo.

**Solución**: Configurar estrategia de resolución en Settings:
- `latest_wins`: El cambio más reciente prevalece
- `manual`: Requiere intervención manual
- `moodle_priority`: Moodle siempre tiene prioridad

## Development

### Estructura Interna

```
xms_sync/
├── lib.php                    # API pública del plugin
├── classes/
│   ├── api/
│   │   ├── handler.php        # Maneja llamadas al API Gateway
│   │   └── client.php         # HTTP client wrapper
│   ├── task/
│   │   └── sync_task.php      # Scheduled task para sync periódico
│   └── event/
│       └── user_synced.php    # Event cuando usuario se sincroniza
├── db/
│   ├── install.xml            # Schema: mdl_xms_sync_log
│   └── events.xml             # Observer para user_created, user_updated
└── tests/
    ├── api_test.php           # Tests de API calls
    ├── sync_test.php          # Tests de lógica de sync
    └── fixtures/
        └── sample_users.json  # Datos de prueba
```

### Agregar Nueva Funcionalidad

1. Crear clase en `classes/`
2. Agregar tests en `tests/`
3. Actualizar `version.php` (incrementar version)
4. Documentar en este README y API.md

## Contributing

Ver [CONTRIBUTING.md](../../CONTRIBUTING.md) del proyecto principal.

## License

[License]
```

**plugins/moodle/xms_sync/API.md**
```markdown
# XMS Sync Plugin - API Reference

Documentación de la API interna del plugin y endpoints que consume.

## API Interna (PHP)

### Funciones Globales

#### `xms_sync_user(array $user_data): array`

Sincroniza un usuario con el API Gateway.

**Parameters:**
- `$user_data` (array): Datos del usuario
  - `username` (string, required): Username único
  - `email` (string, required): Email
  - `firstname` (string, required): Nombre
  - `lastname` (string, required): Apellido
  - `idnumber` (string, optional): ID externo

**Returns:**
- (array): Resultado de la sincronización
  - `success` (bool): True si exitoso
  - `user_id` (int): ID del usuario en Moodle
  - `external_id` (string): ID en sistema externo
  - `error` (string): Mensaje de error si success=false

**Example:**
```php
$result = xms_sync_user([
    'username' => 'jsmith',
    'email' => 'jsmith@example.com',
    'firstname' => 'Jane',
    'lastname' => 'Smith'
]);
```

#### `xms_sync_course(array $course_data): array`

Sincroniza un curso con el API Gateway.

**Parameters:**
- `$course_data` (array): Datos del curso
  - `shortname` (string, required): Nombre corto único
  - `fullname` (string, required): Nombre completo
  - `category` (int, required): ID de categoría
  - `summary` (string, optional): Descripción

**Returns:**
- (array): Resultado
  - `success` (bool)
  - `course_id` (int)
  - `error` (string)

**Example:**
```php
$result = xms_sync_course([
    'shortname' => 'INTRO101',
    'fullname' => 'Introduction to Programming',
    'category' => 1
]);
```

### Clases

#### `\local_xms_sync\api\handler`

Maneja las comunicaciones con el API Gateway.

**Methods:**

##### `sync_user(stdClass $user): array`

**Description:** Sincroniza un usuario de Moodle con API Gateway.

**Parameters:**
- `$user` (stdClass): Objeto usuario de Moodle

**Returns:**
- (array): Response del API

**Example:**
```php
$handler = new \local_xms_sync\api\handler();
$moodle_user = $DB->get_record('user', ['id' => 123]);
$response = $handler->sync_user($moodle_user);
```

##### `get_external_user(string $username): ?stdClass`

**Description:** Obtiene datos de usuario desde sistema externo.

**Parameters:**
- `$username` (string): Username a buscar

**Returns:**
- (stdClass|null): Datos del usuario o null si no existe

**Example:**
```php
$handler = new \local_xms_sync\api\handler();
$external_user = $handler->get_external_user('jsmith');
if ($external_user) {
    echo "Email: {$external_user->email}";
}
```

## API Gateway Endpoints (Consumidos por Plugin)

Base URL: Configurado en `xms_sync/api_url` (default: http://api-gateway:3000)

### Authentication

Todos los endpoints requieren autenticación vía Bearer token:

```
Authorization: Bearer YOUR_API_KEY
```

### POST /api/v1/users/sync

Sincroniza datos de usuario.

**Request:**
```http
POST /api/v1/users/sync HTTP/1.1
Host: api-gateway:3000
Authorization: Bearer abc123...
Content-Type: application/json

{
  "source": "moodle",
  "user": {
    "username": "jsmith",
    "email": "jsmith@example.com",
    "first_name": "Jane",
    "last_name": "Smith",
    "external_id": "12345"
  },
  "timestamp": "2026-01-03T10:30:00Z"
}
```

**Response (200 OK):**
```json
{
  "success": true,
  "user_id": "ext_67890",
  "synced_at": "2026-01-03T10:30:05Z",
  "conflicts": []
}
```

**Response (409 Conflict):**
```json
{
  "success": false,
  "error": {
    "code": "CONFLICT",
    "message": "User modified in both systems",
    "conflicts": [
      {
        "field": "email",
        "moodle_value": "jsmith@example.com",
        "external_value": "jane.smith@example.com",
        "suggestion": "latest_wins"
      }
    ]
  }
}
```

**Error Codes:**
- `200` - Success
- `400` - Bad Request (invalid data)
- `401` - Unauthorized (invalid API key)
- `409` - Conflict (sync conflict detected)
- `500` - Internal Server Error

### GET /api/v1/users/:username

Obtiene datos de usuario desde sistema externo.

**Request:**
```http
GET /api/v1/users/jsmith HTTP/1.1
Host: api-gateway:3000
Authorization: Bearer abc123...
```

**Response (200 OK):**
```json
{
  "username": "jsmith",
  "email": "jane.smith@example.com",
  "first_name": "Jane",
  "last_name": "Smith",
  "external_id": "67890",
  "last_modified": "2026-01-02T15:20:00Z"
}
```

**Response (404 Not Found):**
```json
{
  "error": {
    "code": "USER_NOT_FOUND",
    "message": "User jsmith does not exist"
  }
}
```

### POST /api/v1/courses/sync

Sincroniza datos de curso.

**Request:**
```http
POST /api/v1/courses/sync HTTP/1.1
Host: api-gateway:3000
Authorization: Bearer abc123...
Content-Type: application/json

{
  "source": "moodle",
  "course": {
    "shortname": "INTRO101",
    "fullname": "Introduction to Programming",
    "summary": "Learn basics of programming",
    "category": "Computer Science",
    "external_id": "course_123"
  }
}
```

**Response:**
Similar structure to `/users/sync`.

## Event Handlers

El plugin escucha los siguientes eventos de Moodle:

### `\core\event\user_created`

**Triggered:** Cuando se crea un usuario en Moodle
**Action:** Sincroniza automáticamente con API Gateway

### `\core\event\user_updated`

**Triggered:** Cuando se actualiza un usuario
**Action:** Sincroniza cambios con API Gateway

### `\core\event\course_created`

**Triggered:** Cuando se crea un curso
**Action:** Sincroniza curso con API Gateway

## Scheduled Tasks

### `\local_xms_sync\task\sync_task`

**Frequency:** Cada 15 minutos (configurable en `xms_sync/sync_interval`)
**Action:** Sincroniza todos los usuarios y cursos modificados desde última ejecución

**Manual execution:**
```bash
docker compose exec moodle php admin/cli/scheduled_task.php --execute='\local_xms_sync\task\sync_task'
```

## Error Handling

### Códigos de Error Internos

| Código | Descripción | Acción Sugerida |
|--------|-------------|-----------------|
| `XMS_SYNC_ERR_API_UNREACHABLE` | No se puede conectar al API Gateway | Verificar configuración y conectividad |
| `XMS_SYNC_ERR_AUTH_FAILED` | Fallo de autenticación | Verificar API key |
| `XMS_SYNC_ERR_CONFLICT` | Conflicto de datos | Revisar estrategia de resolución |
| `XMS_SYNC_ERR_VALIDATION` | Datos inválidos | Verificar formato de datos |
| `XMS_SYNC_ERR_UNKNOWN` | Error desconocido | Revisar logs |

### Logging

Todos los sync operations se registran en tabla `mdl_xms_sync_log`:

```sql
SELECT * FROM mdl_xms_sync_log
WHERE timecreated > UNIX_TIMESTAMP() - 3600
ORDER BY timecreated DESC;
```

Columns:
- `id`: ID único
- `entity_type`: 'user' | 'course'
- `entity_id`: ID local (Moodle)
- `external_id`: ID en sistema externo
- `action`: 'create' | 'update' | 'delete'
- `status`: 'success' | 'failed' | 'conflict'
- `error_message`: Mensaje de error (si status != success)
- `timecreated`: Timestamp

## Rate Limiting

API Gateway implementa rate limiting:
- **Límite**: 100 requests/minuto por API key
- **Header**: `X-RateLimit-Remaining` indica requests restantes
- **Error**: HTTP 429 Too Many Requests

**Handling en plugin:**
```php
// Implementa exponential backoff
$handler->sync_user($user); // Reintenta automáticamente con backoff
```

## Webhooks (Futuro)

Planeado para v2.0: API Gateway podrá enviar webhooks a Moodle cuando datos cambian en sistema externo.

**Endpoint propuesto:** `POST /local/xms_sync/webhook.php`

---

*Última actualización: 2026-01-03*
```

### 4.2 Templates de Documentación

Los templates completos están incluidos en la sección anterior. Resumen:

1. **README.md del proyecto**: Visión general, quick start, links
2. **CONTRIBUTING.md**: Workflow, estándares, testing
3. **README.md por subsistema**: Plugins disponibles, convenciones específicas
4. **README.md por plugin**: Features, instalación, configuración, troubleshooting
5. **API.md por plugin**: Documentación detallada de API interna y endpoints

---

## 5. INTEGRACIÓN CON CLAUDE CODE

### 5.1 Archivo CLAUDE.md Principal

**Ubicación:** `.claude/CLAUDE.md`

```markdown
# XMS Base - Multi-CMS/LMS Development Platform

## Project Context

This is a multi-system development environment for building plugins and themes across multiple CMS/LMS platforms using Docker containers with hot reload capabilities.

## Active Systems

1. **Moodle 4.3+** (PHP-based LMS)
   - Location: `plugins/moodle/`
   - Docker service: `moodle`
   - URL: http://moodle.local
   - Conventions: `.claude/rules/plugins/moodle.md`

2. **Canvas LMS** (Ruby/JS-based LMS)
   - Location: `plugins/canvas/`
   - Docker service: `canvas`
   - URL: http://canvas.local
   - Conventions: `.claude/rules/plugins/canvas.md`

3. **WordPress 6.4+** (PHP-based CMS)
   - Location: `plugins/wordpress/`, `themes/wordpress/`
   - Docker service: `wordpress`
   - URL: http://wordpress.local
   - Conventions: `.claude/rules/plugins/wordpress.md`

4. **Drupal 10.x** (PHP-based CMS)
   - Location: `plugins/drupal/`, `themes/drupal/`
   - Docker service: `drupal`
   - URL: http://drupal.local
   - Conventions: `.claude/rules/plugins/drupal.md`

## Shared Services

- **API Gateway**: Node.js/Express - `services/api-gateway/` - Port 3000
- **Authentication Service**: `services/authentication/`
- **Sync Service**: `services/sync/` - Handles data sync between systems
- **Logging Service**: `services/logging/` - Centralized logging

## Technology Stack

### Languages
- PHP 8.1+ (Moodle, WordPress, Drupal)
- Ruby 3.x (Canvas)
- JavaScript/TypeScript (Frontend, Canvas, Services)
- Python 3.9+ (Utilities, Scripts)

### Infrastructure
- Docker Compose with Watch mode (hot reload)
- PostgreSQL 15+ (primary database)
- Redis 7+ (caching)
- Nginx (reverse proxy)

### Development Tools
- PHPUnit, Jest, Pytest (testing frameworks)
- Prettier, ESLint, PHP_CodeSniffer (linting)
- XDebug (PHP debugging)
- Git (version control)

## Key Architectural Principles

1. **Respect Native Conventions**: Each CMS/LMS has its own coding standards and patterns. Follow them strictly within their plugin directories.

2. **Service Layer for Common Logic**: Cross-system functionality lives in `/services/`, not in individual plugins.

3. **Path-Specific Rules**: Use `.claude/rules/` with frontmatter `paths` to apply conventions automatically based on file location.

4. **Plugin Isolation**: Each plugin is self-contained with its own documentation, tests, and .claude/CLAUDE.md file.

5. **Hot Reload First**: All Docker services use watch mode for immediate code reflection without rebuilds.

## Common Commands

### Docker Operations
```bash
# Start all systems with hot reload
docker compose watch

# Start specific system
docker compose watch moodle

# View logs
docker compose logs -f <service>

# Restart service
docker compose restart <service>

# Execute command in service
docker compose exec <service> <command>
```

### Plugin Development
```bash
# Generate new plugin scaffold
/plugin-generator <cms> <plugin-name>

# Run tests for specific plugin
npm run test -- plugins/<cms>/<plugin>

# Lint and auto-fix
npm run lint:fix
```

### Testing
```bash
# Run all tests
npm run test:all

# Run tests with coverage
npm run test:coverage

# Run specific CMS tests
npm run test:moodle
npm run test:canvas
npm run test:wordpress
npm run test:drupal
```

## Project Structure

```
XMS-base/
├── .claude/                 # Claude Code configuration
│   ├── CLAUDE.md           # This file
│   ├── settings.json       # Hooks and preferences
│   ├── rules/              # Path-specific coding rules
│   └── hooks/              # Automation scripts
├── docker/                 # Docker configurations
├── plugins/                # CMS/LMS plugins
│   ├── moodle/
│   ├── canvas/
│   ├── wordpress/
│   └── drupal/
├── services/               # Shared services
├── themes/                 # Themes/templates
├── scripts/                # Utility scripts
├── tests/                  # Integration tests
└── docs/                   # Documentation
```

## File Naming Conventions

### By CMS
- **Moodle**: snake_case (e.g., `xms_sync_plugin.php`)
- **Canvas**: kebab-case (e.g., `xms-lti-tool.js`)
- **WordPress**: kebab-case with prefixes (e.g., `xms-plugin-name.php`)
- **Drupal**: snake_case (e.g., `xms_module_name.module`)

### Services
- **JavaScript/TypeScript**: camelCase (e.g., `authService.ts`)
- **Python**: snake_case (e.g., `sync_handler.py`)
- **Config files**: kebab-case (e.g., `docker-compose.yml`)

## Path-Specific Behavior

When working in:
- `plugins/moodle/`: Apply Moodle coding standards (PEAR), use PHPUnit
- `plugins/canvas/`: Use JavaScript/TypeScript, Prettier formatting
- `plugins/wordpress/`: WordPress Coding Standards, WordPress function prefixes
- `plugins/drupal/`: Drupal Coding Standards, use Drupal APIs
- `services/`: Node.js conventions, ESLint, Prettier
- `docker/`: YAML best practices, use environment variables

See `.claude/rules/` for detailed conventions per path.

## Testing Strategy

### Coverage Requirements
- **Minimum**: 70% line coverage for all code
- **New features**: 80% coverage required
- **Critical paths**: 90% coverage (auth, sync, data operations)

### Test Organization
```
<plugin-or-service>/tests/
├── unit/           # Isolated unit tests
├── integration/    # Integration with CMS/services
└── fixtures/       # Test data
```

## API Standards

All services and plugins exposing APIs must follow:
- REST principles
- JSON request/response
- Bearer token authentication
- Consistent error format: `{ "error": { "code": "CODE", "message": "..." } }`
- Documented in `API.md` file

See `.claude/rules/api.md` for complete API conventions.

## Security Requirements

1. **No hardcoded secrets**: Use environment variables
2. **API authentication**: All protected endpoints require bearer token
3. **SQL injection prevention**: Use parameterized queries (PDO, $DB, etc.)
4. **Input validation**: Sanitize all user inputs
5. **HTTPS in production**: HTTP only for local development
6. **Rate limiting**: Implement on public APIs

Before any PR, run:
```bash
/security-review
```

## Docker Watch Mode Details

Using Docker Compose Watch (GA since v2.22.0):

### Sync Actions
- **sync**: Files sync without container restart (source code)
- **sync+restart**: Files sync and container restarts (config files)
- **rebuild**: Image rebuilt and container replaced (Dockerfile, dependencies)

### Configured Watches
- **PHP files** (Moodle, WordPress, Drupal): sync (hot reload via opcache settings)
- **JS/TS files** (Canvas, services): sync (watched by nodemon/webpack)
- **Config files**: sync+restart
- **Dockerfile**: rebuild

## Environment Variables

### Required
- `DB_PASSWORD`: Database password
- `MOODLE_ADMIN_PASSWORD`: Moodle admin password
- API keys for external services

### Optional
- `DB_USER`: Database user (default: xms_admin)
- Various CMS-specific settings

Copy `.env.example` to `.env` and configure.

## Troubleshooting

### Hot Reload Not Working
1. Check `docker compose watch` is running
2. Verify volume mounts in docker-compose.yml
3. Check file permissions (should be readable by container user)
4. Review logs: `docker compose logs -f <service>`

### Database Connection Issues
1. Ensure PostgreSQL is healthy: `docker compose ps postgres`
2. Check environment variables in .env
3. Verify network connectivity: `docker compose exec <service> ping postgres`

### Plugin Not Visible in CMS
1. Ensure plugin is in correct directory
2. Check plugin naming follows CMS conventions
3. Purge cache in CMS admin
4. Review CMS logs for errors

## Active Development Focus

Current priorities:
1. Moodle sync plugin (xms_sync)
2. API Gateway authentication
3. Shared logging service
4. Documentation templates

## Custom Skills Available

- `/plugin-generator` - Generate plugin scaffold for any CMS
- `/docker-init` - Initialize new CMS in Docker environment
- `/api-docs-gen` - Generate API documentation from code

## Additional Resources

- Architecture docs: `docs/architecture/ARCHITECTURE.md`
- API reference: `docs/api/API_REFERENCE.md`
- Plugin development guide: `docs/guides/PLUGIN_DEVELOPMENT.md`
- Contributing guide: `CONTRIBUTING.md`

---

Last updated: 2026-01-03
```

### 5.2 Reglas Path-Specific

**`.claude/rules/plugins/moodle.md`**

```markdown
---
paths: plugins/moodle/**, docker/moodle/**
---

# Moodle Development Rules

## Code Standards

- **Coding Style**: PEAR (enforced by PHP_CodeSniffer)
- **Indentation**: 4 spaces (no tabs)
- **Naming**:
  - Functions: `xms_<plugin>_<action>()`
  - Classes: `\local_xms_<plugin>\<namespace>\<classname>`
  - Database tables: `{xms_<plugin>_<table>}` (braces for Moodle prefix)
  - Constants: `XMS_<PLUGIN>_<CONSTANT>`

## Plugin Structure

```
xms_<name>/
├── version.php          # REQUIRED: Version info
├── lib.php              # REQUIRED: Main functions
├── db/
│   ├── install.xml      # Database schema
│   ├── upgrade.php      # Upgrade scripts
│   └── events.xml       # Event observers
├── classes/
│   ├── api/             # API handlers
│   ├── task/            # Scheduled tasks
│   └── event/           # Event classes
├── tests/               # PHPUnit tests (REQUIRED)
│   ├── *_test.php
│   └── fixtures/
├── lang/
│   └── en/
│       └── local_xms_<name>.php  # English strings
├── .claude/
│   └── CLAUDE.md        # Plugin context
├── README.md
├── INSTALLATION.md
└── API.md
```

## Required Files

### version.php
```php
<?php
defined('MOODLE_INTERNAL') || die();

$plugin->component = 'local_xms_<name>';
$plugin->version = 2026010300;  // YYYYMMDDXX format
$plugin->requires = 2023042400; // Moodle 4.3+
$plugin->maturity = MATURITY_STABLE;
$plugin->release = 'v1.0.0';
```

### lib.php
```php
<?php
defined('MOODLE_INTERNAL') || die();

/**
 * Main plugin functions go here.
 *
 * @package    local_xms_<name>
 * @copyright  2026 XMS Development Team
 * @license    http://www.gnu.org/copyleft/gpl.html GNU GPL v3 or later
 */

/**
 * Example function
 *
 * @param stdClass $user Moodle user object
 * @return bool True on success
 */
function xms_<name>_sync_user($user) {
    global $DB;

    // Implementation...

    return true;
}
```

## Database Access

Always use Moodle's `$DB` object:

```php
global $DB;

// Get single record
$user = $DB->get_record('user', ['id' => $userid], '*', MUST_EXIST);

// Get multiple records
$users = $DB->get_records('user', ['auth' => 'xms']);

// Insert
$record = new stdClass();
$record->field1 = 'value';
$id = $DB->insert_record('xms_<plugin>_table', $record);

// Update
$record->id = $id;
$record->field2 = 'new value';
$DB->update_record('xms_<plugin>_table', $record);

// Delete
$DB->delete_records('xms_<plugin>_table', ['id' => $id]);

// Custom SQL (use sparingly)
$sql = "SELECT * FROM {xms_<plugin>_table} WHERE field1 = :value";
$records = $DB->get_records_sql($sql, ['value' => 'something']);
```

## Testing

Use Moodle's PHPUnit framework:

```php
<?php
namespace local_xms_<name>;

defined('MOODLE_INTERNAL') || die();

/**
 * Test class
 *
 * @package    local_xms_<name>
 * @category   test
 * @copyright  2026 XMS Development Team
 * @license    http://www.gnu.org/copyleft/gpl.html GNU GPL v3 or later
 */
class api_test extends \advanced_testcase {

    /**
     * Setup before each test
     */
    protected function setUp(): void {
        parent::setUp();
        $this->resetAfterTest(true);
    }

    /**
     * Test user sync
     */
    public function test_sync_user() {
        global $DB;

        // Create test user
        $user = $this->getDataGenerator()->create_user();

        // Test function
        $result = xms_<name>_sync_user($user);

        // Assertions
        $this->assertTrue($result);
        $this->assertTrue($DB->record_exists('xms_<name>_log', ['userid' => $user->id]));
    }
}
```

Run tests:
```bash
docker compose exec moodle php vendor/bin/phpunit local/xms_<name>/tests/
```

## Event Handling

### Defining Events

```php
<?php
namespace local_xms_<name>\event;

defined('MOODLE_INTERNAL') || die();

/**
 * User synced event
 */
class user_synced extends \core\event\base {

    protected function init() {
        $this->data['crud'] = 'c';
        $this->data['edulevel'] = self::LEVEL_OTHER;
        $this->data['objecttable'] = 'user';
    }

    public static function get_name() {
        return get_string('event_user_synced', 'local_xms_<name>');
    }

    public function get_description() {
        return "User {$this->objectid} was synced with external system.";
    }
}
```

### Observing Events

**db/events.php:**
```php
<?php
defined('MOODLE_INTERNAL') || die();

$observers = [
    [
        'eventname' => '\core\event\user_created',
        'callback' => '\local_xms_<name>\observer::user_created',
    ],
    [
        'eventname' => '\core\event\user_updated',
        'callback' => '\local_xms_<name>\observer::user_updated',
    ],
];
```

**classes/observer.php:**
```php
<?php
namespace local_xms_<name>;

defined('MOODLE_INTERNAL') || die();

class observer {

    public static function user_created(\core\event\user_created $event) {
        $user = $event->get_record_snapshot('user', $event->objectid);
        xms_<name>_sync_user($user);
    }

    public static function user_updated(\core\event\user_updated $event) {
        $user = $event->get_record_snapshot('user', $event->objectid);
        xms_<name>_sync_user($user);
    }
}
```

## Scheduled Tasks

**classes/task/sync_task.php:**
```php
<?php
namespace local_xms_<name>\task;

defined('MOODLE_INTERNAL') || die();

class sync_task extends \core\task\scheduled_task {

    public function get_name() {
        return get_string('task_sync', 'local_xms_<name>');
    }

    public function execute() {
        global $DB;

        mtrace("Starting sync task...");

        // Get users modified since last sync
        $lastrun = $this->get_last_run_time();
        $users = $DB->get_records_select('user', 'timemodified > ?', [$lastrun]);

        foreach ($users as $user) {
            xms_<name>_sync_user($user);
            mtrace("Synced user: {$user->username}");
        }

        mtrace("Sync task completed.");
    }
}
```

**db/tasks.php:**
```php
<?php
defined('MOODLE_INTERNAL') || die();

$tasks = [
    [
        'classname' => '\local_xms_<name>\task\sync_task',
        'blocking' => 0,
        'minute' => '*/15',  // Every 15 minutes
        'hour' => '*',
        'day' => '*',
        'month' => '*',
        'dayofweek' => '*',
    ],
];
```

## Localization

**lang/en/local_xms_<name>.php:**
```php
<?php
defined('MOODLE_INTERNAL') || die();

$string['pluginname'] = 'XMS Sync';
$string['xms_<name>:manage'] = 'Manage XMS sync settings';
$string['api_url'] = 'API Gateway URL';
$string['api_url_desc'] = 'URL of the XMS API Gateway';
$string['api_key'] = 'API Key';
$string['api_key_desc'] = 'API key for authentication';
$string['event_user_synced'] = 'User synced';
$string['task_sync'] = 'Sync users and courses';
```

## Settings

**settings.php:**
```php
<?php
defined('MOODLE_INTERNAL') || die();

if ($hassiteconfig) {
    $settings = new admin_settingpage('local_xms_<name>', get_string('pluginname', 'local_xms_<name>'));

    $settings->add(new admin_setting_configtext(
        'local_xms_<name>/api_url',
        get_string('api_url', 'local_xms_<name>'),
        get_string('api_url_desc', 'local_xms_<name>'),
        'http://api-gateway:3000',
        PARAM_URL
    ));

    $settings->add(new admin_setting_configpasswordunmask(
        'local_xms_<name>/api_key',
        get_string('api_key', 'local_xms_<name>'),
        get_string('api_key_desc', 'local_xms_<name>'),
        ''
    ));

    $ADMIN->add('localplugins', $settings);
}
```

## Security

1. **Always check capabilities:**
   ```php
   require_login();
   require_capability('local/xms_<name>:manage', context_system::instance());
   ```

2. **Validate inputs:**
   ```php
   $param = required_param('id', PARAM_INT);
   $username = clean_param($input, PARAM_USERNAME);
   ```

3. **Use Moodle's output functions:**
   ```php
   echo $OUTPUT->header();
   echo $OUTPUT->heading(get_string('pluginname', 'local_xms_<name>'));
   echo $OUTPUT->footer();
   ```

4. **Protect against CSRF:**
   ```php
   require_sesskey();
   ```

## Documentation Requirements

Every plugin must have:
- [ ] README.md with overview and features
- [ ] INSTALLATION.md with step-by-step install
- [ ] API.md if exposing API functions
- [ ] PHPDoc comments on all functions and classes
- [ ] Language strings for all user-facing text

## References

- [Moodle Developer Documentation](https://moodledev.io/)
- [Coding Style](https://moodledev.io/general/development/policies/codingstyle)
- [Plugin Development](https://moodledev.io/docs/apis)
- [Database API](https://moodledev.io/docs/apis/core/dml)
- [Testing](https://moodledev.io/general/development/tools/phpunit)

---

When working with Moodle plugins, always check the official documentation and existing core plugins for patterns and best practices.
```

### 5.3 Hooks Configuration

**`.claude/settings.json`**

```json
{
  "alwaysThinkingEnabled": true,
  "hooks": {
    "SessionStart": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "bash \"$CLAUDE_PROJECT_DIR\"/.claude/hooks/setup-env.sh",
            "timeout": 10
          }
        ]
      }
    ],
    "PostToolUse": [
      {
        "matcher": "Write|Edit",
        "hooks": [
          {
            "type": "command",
            "command": "bash \"$CLAUDE_PROJECT_DIR\"/.claude/hooks/auto-format.sh",
            "timeout": 30
          }
        ]
      }
    ],
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "python3 \"$CLAUDE_PROJECT_DIR\"/.claude/hooks/bash-validator.py",
            "timeout": 10
          }
        ]
      }
    ]
  }
}
```

**`.claude/hooks/setup-env.sh`**

```bash
#!/bin/bash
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
```

**`.claude/hooks/auto-format.sh`**

```bash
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
```

**`.claude/hooks/bash-validator.py`**

```python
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
```

### 5.4 Skills Personalizados

**`.claude/skills/plugin-generator/SKILL.md`**

```markdown
---
name: plugin-generator
description: Genera scaffold de plugin para CMS/LMS específico
allowed-tools: Write, Bash, Read, Glob
---

# Plugin Generator Skill

Genera la estructura completa de un plugin siguiendo las convenciones del CMS objetivo.

## Uso

```
/plugin-generator <cms> <plugin-name>
```

**Parámetros:**
- `<cms>`: moodle | canvas | wordpress | drupal
- `<plugin-name>`: Nombre del plugin (sin prefijo)

**Ejemplo:**
```
/plugin-generator moodle user_sync
```

Genera:
```
plugins/moodle/xms_user_sync/
├── .claude/
│   └── CLAUDE.md
├── version.php
├── lib.php
├── db/
│   └── install.xml
├── classes/
├── tests/
│   └── basic_test.php
├── lang/en/
│   └── local_xms_user_sync.php
├── README.md
├── INSTALLATION.md
└── API.md
```

## Implementación

Cuando el usuario invoca `/plugin-generator <cms> <plugin-name>`:

1. **Validar parámetros**
   - CMS debe ser uno de: moodle, canvas, wordpress, drupal
   - Plugin name debe seguir convenciones del CMS

2. **Determinar estructura según CMS**
   - Leer `.claude/rules/plugins/<cms>.md` para convenciones
   - Usar templates apropiados

3. **Crear directorios**
   ```bash
   mkdir -p plugins/<cms>/<prefixed-plugin-name>/{...subdirs...}
   ```

4. **Generar archivos base**
   - version.php / package.json según CMS
   - README.md, INSTALLATION.md, API.md desde templates
   - Archivos de configuración del CMS
   - Tests básicos
   - .claude/CLAUDE.md con contexto del plugin

5. **Confirmar con usuario**
   ```
   ✓ Plugin <plugin-name> generado en plugins/<cms>/<prefixed-name>/

   Próximos pasos:
   1. cd plugins/<cms>/<prefixed-name>
   2. Editar README.md con descripción del plugin
   3. docker compose watch <cms>
   4. Desarrollar funcionalidad
   5. Ejecutar tests: npm run test -- plugins/<cms>/<prefixed-name>
   ```

## Templates

### Moodle

**version.php**
```php
<?php
defined('MOODLE_INTERNAL') || die();

$plugin->component = 'local_xms_<name>';
$plugin->version = {{CURRENT_DATE_YYYYMMDD}}00;
$plugin->requires = 2023042400; // Moodle 4.3
$plugin->maturity = MATURITY_ALPHA;
$plugin->release = 'v0.1.0';
```

**lib.php**
```php
<?php
defined('MOODLE_INTERNAL') || die();

/**
 * <Plugin description>
 *
 * @package    local_xms_<name>
 * @copyright  {{YEAR}} XMS Development Team
 * @license    http://www.gnu.org/copyleft/gpl.html GNU GPL v3 or later
 */
```

**tests/basic_test.php**
```php
<?php
namespace local_xms_<name>;

defined('MOODLE_INTERNAL') || die();

class basic_test extends \advanced_testcase {

    protected function setUp(): void {
        parent::setUp();
        $this->resetAfterTest(true);
    }

    public function test_plugin_installed() {
        // Test básico que el plugin está instalado
        $plugin = \core_plugin_manager::instance()->get_plugin_info('local_xms_<name>');
        $this->assertNotNull($plugin);
    }
}
```

### WordPress

**xms-<name>.php** (main plugin file)
```php
<?php
/**
 * Plugin Name: XMS <Name>
 * Plugin URI: https://example.com
 * Description: <Plugin description>
 * Version: 0.1.0
 * Author: XMS Development Team
 * Author URI: https://example.com
 * License: GPL-2.0+
 * Text Domain: xms-<name>
 */

// If this file is called directly, abort.
if (!defined('WPINC')) {
    die;
}

define('XMS_<NAME>_VERSION', '0.1.0');
define('XMS_<NAME>_PLUGIN_DIR', plugin_dir_path(__FILE__));

// Activation/deactivation hooks
register_activation_hook(__FILE__, 'xms_<name>_activate');
register_deactivation_hook(__FILE__, 'xms_<name>_deactivate');

function xms_<name>_activate() {
    // Activation code
}

function xms_<name>_deactivate() {
    // Deactivation code
}

// Include main plugin class
require_once XMS_<NAME>_PLUGIN_DIR . 'includes/class-xms-<name>.php';

// Initialize plugin
function xms_<name>_init() {
    $plugin = new XMS_<Name>();
    $plugin->run();
}
add_action('plugins_loaded', 'xms_<name>_init');
```

### Canvas (LTI Tool)

**package.json**
```json
{
  "name": "xms-<name>",
  "version": "0.1.0",
  "description": "<Plugin description>",
  "main": "src/index.js",
  "scripts": {
    "dev": "nodemon src/index.js",
    "test": "jest",
    "lint": "eslint src/",
    "format": "prettier --write \"src/**/*.{js,ts,json}\""
  },
  "dependencies": {
    "express": "^4.18.0",
    "ltijs": "^5.9.0"
  },
  "devDependencies": {
    "jest": "^29.0.0",
    "nodemon": "^3.0.0",
    "eslint": "^8.0.0",
    "prettier": "^3.0.0"
  }
}
```

### Drupal

**xms_<name>.info.yml**
```yaml
name: 'XMS <Name>'
type: module
description: '<Plugin description>'
core_version_requirement: ^10
package: 'XMS'
dependencies:
  - drupal:node
  - drupal:user
```

**xms_<name>.module**
```php
<?php

/**
 * @file
 * XMS <Name> module file.
 */

use Drupal\Core\Routing\RouteMatchInterface;

/**
 * Implements hook_help().
 */
function xms_<name>_help($route_name, RouteMatchInterface $route_match) {
  switch ($route_name) {
    case 'help.page.xms_<name>':
      return '<p>' . t('<Plugin description>') . '</p>';
  }
}
```

## Notas

- Reemplazar `<name>`, `<Name>`, `{{YEAR}}`, `{{CURRENT_DATE_YYYYMMDD}}` con valores apropiados
- Seguir convenciones de naming del CMS
- Generar .claude/CLAUDE.md con contexto específico del plugin
- Incluir instrucciones de instalación en INSTALLATION.md
```

---

## 6. DESARROLLO DE PLUGINS POR SISTEMA

### 6.1 Moodle - Guía Rápida

**Tipo de Plugin Recomendado**: `local` (para funcionalidad general)

**Estructura Mínima**:
```
plugins/moodle/xms_<name>/
├── version.php          # REQUERIDO
├── lib.php              # REQUERIDO (puede estar vacío)
├── db/install.xml       # Schema de BD
├── classes/             # Autoloaded classes
├── tests/               # PHPUnit tests
└── lang/en/             # Strings de idioma
```

**Comando de Desarrollo**:
```bash
docker compose watch moodle
```

**Testing**:
```bash
docker compose exec moodle php vendor/bin/phpunit local/xms_<name>/tests/
```

**Referencias**:
- [Plugin Types](https://moodledev.io/docs/apis/plugintypes)
- [Database API](https://moodledev.io/docs/apis/core/dml)
- [Events](https://moodledev.io/docs/apis/core/events)

### 6.2 Canvas LMS - Guía Rápida

**Tipo de Plugin**: LTI Tool (External App)

**Estructura**:
```
plugins/canvas/xms-<name>/
├── package.json
├── src/
│   ├── index.js        # Express server
│   ├── routes/         # LTI routes
│   └── views/          # Frontend
├── config/
│   └── lti-config.json # LTI configuration
└── tests/
```

**Comando de Desarrollo**:
```bash
docker compose watch canvas
```

**Testing**:
```bash
docker compose exec canvas npm test
```

**Referencias**:
- [Canvas LTI Documentation](https://canvas.instructure.com/doc/api/file.tools_intro.html)
- [LTI.js Library](https://cvmcosta.me/ltijs)

### 6.3 WordPress - Guía Rápida

**Estructura**:
```
plugins/wordpress/xms-<name>/
├── xms-<name>.php      # Main plugin file
├── includes/           # Core classes
├── admin/              # Admin interface
├── public/             # Public-facing
└── tests/              # PHPUnit tests
```

**Comando de Desarrollo**:
```bash
docker compose watch wordpress
```

**Testing**:
```bash
docker compose exec wordpress vendor/bin/phpunit
```

**Referencias**:
- [Plugin Handbook](https://developer.wordpress.org/plugins/)
- [Coding Standards](https://developer.wordpress.org/coding-standards/)

### 6.4 Drupal - Guía Rápida

**Estructura**:
```
plugins/drupal/xms_<name>/
├── xms_<name>.info.yml
├── xms_<name>.module
├── src/                # PSR-4 classes
│   ├── Controller/
│   └── Form/
├── config/             # Configuration
└── tests/              # PHPUnit tests
```

**Comando de Desarrollo**:
```bash
docker compose watch drupal
```

**Testing**:
```bash
docker compose exec drupal vendor/bin/phpunit modules/custom/xms_<name>
```

**Referencias**:
- [Module Development](https://www.drupal.org/docs/creating-modules)
- [Coding Standards](https://www.drupal.org/docs/develop/standards)

---

## 7. PLAN DE IMPLEMENTACIÓN POR FASES

### FASE 0: Preparación (Semana 1)

**Objetivo**: Establecer infraestructura base y documentación

**Tareas**:
- [x] Crear estructura de directorios
- [ ] Configurar Docker Compose con watch mode
- [ ] Crear archivos de configuración base (.env.example, docker configs)
- [ ] Escribir CLAUDE.md principal y rules básicas
- [ ] Configurar hooks de Claude Code
- [ ] Documentar en README.md y CONTRIBUTING.md
- [ ] Crear templates de documentación

**Entregables**:
- Proyecto base con Docker funcional
- Documentación inicial completa
- Claude Code configurado y operativo

### FASE 1: Sistema Piloto - Moodle (Semanas 2-3)

**Objetivo**: Implementar primer plugin completo como referencia

**Tareas**:
- [ ] Setup Moodle en Docker con hot reload
- [ ] Desarrollar plugin piloto: xms_sync
  - Sincronización de usuarios
  - API REST
  - Event handlers
  - Scheduled tasks
- [ ] Tests completos (≥80% coverage)
- [ ] Documentación completa (README, INSTALLATION, API)
- [ ] Verificar hot reload funciona correctamente

**Entregables**:
- Plugin xms_sync funcional
- Patrón documentado para futuros plugins Moodle
- Guía de desarrollo Moodle completa

### FASE 2: Servicios Compartidos (Semanas 4-5)

**Objetivo**: Crear capa de servicios agnóstica al CMS

**Tareas**:
- [ ] Desarrollar API Gateway (Node.js/Express)
  - Autenticación JWT
  - Rate limiting
  - Logging
  - API documentation (OpenAPI/Swagger)
- [ ] Servicio de Autenticación
  - Manejo de tokens
  - Integración con CMS
- [ ] Servicio de Logging
  - Centralización de logs
  - Dashboard básico
- [ ] Tests de integración

**Entregables**:
- API Gateway operativo
- Servicios compartidos documentados
- Integración Moodle ↔ Services funcionando

### FASE 3: Segundo CMS - WordPress (Semanas 6-7)

**Objetivo**: Expandir a segundo CMS

**Tareas**:
- [ ] Setup WordPress en Docker
- [ ] Desarrollar plugin WordPress: xms-sync
  - Integración con API Gateway
  - Sincronización de usuarios/posts
- [ ] Crear .claude/rules/plugins/wordpress.md
- [ ] Tests y documentación
- [ ] Verificar hot reload

**Entregables**:
- Plugin WordPress funcional
- Sincronización Moodle ↔ WordPress vía API Gateway
- Patrón WordPress documentado

### FASE 4: Canvas LMS (Semanas 8-9)

**Objetivo**: Integrar Canvas como LTI tool

**Tareas**:
- [ ] Setup Canvas en Docker
- [ ] Desarrollar LTI tool: xms-lti
  - Integración LTI 1.3
  - Sincronización con API Gateway
- [ ] Crear .claude/rules/plugins/canvas.md
- [ ] Tests y documentación

**Entregables**:
- Canvas LTI tool funcional
- Integración multi-sistema operativa

### FASE 5: Drupal CMS (Semanas 10-11)

**Objetivo**: Completar los 4 sistemas objetivo

**Tareas**:
- [ ] Setup Drupal en Docker
- [ ] Desarrollar módulo Drupal: xms_sync
- [ ] Crear .claude/rules/plugins/drupal.md
- [ ] Tests y documentación

**Entregables**:
- Módulo Drupal funcional
- 4 sistemas integrados completamente

### FASE 6: Optimización y Skills (Semanas 12-13)

**Objetivo**: Mejorar DX y automatización

**Tareas**:
- [ ] Implementar skill /plugin-generator
- [ ] Implementar skill /docker-init
- [ ] Implementar skill /api-docs-gen
- [ ] Optimizar hot reload (reducir latencia)
- [ ] Agregar Adminer y Portainer para debugging
- [ ] Crear scripts de utilidad (backup, reset, deploy)
- [ ] Mejorar documentación con ejemplos reales

**Entregables**:
- Skills funcionales
- Herramientas de debugging
- Documentación refinada

### FASE 7: Testing y Seguridad (Semanas 14-15)

**Objetivo**: Asegurar calidad y seguridad

**Tareas**:
- [ ] Aumentar coverage de tests a ≥80% global
- [ ] Tests E2E para flujos críticos
- [ ] Security audit completo
- [ ] Implementar CI/CD pipeline (GitHub Actions)
  - Linting automático
  - Tests automáticos
  - Security scanning
- [ ] Documentar proceso de deployment

**Entregables**:
- Suite de tests completa
- Pipeline CI/CD funcional
- Security assessment report

### FASE 8: Producción y Monitoreo (Semanas 16-17)

**Objetivo**: Preparar para producción

**Tareas**:
- [ ] Configuración Docker para producción
  - Multi-stage builds
  - Secrets management
  - HTTPS/SSL
- [ ] Setup de monitoreo
  - Prometheus + Grafana
  - Alertas
- [ ] Backup automático de bases de datos
- [ ] Documentación de deployment
- [ ] Load testing

**Entregables**:
- Sistema production-ready
- Monitoreo operativo
- Runbooks y playbooks

### FASE 9: Themes y Extensibilidad (Semanas 18-19)

**Objetivo**: Agregar soporte para themes

**Tareas**:
- [ ] Crear estructura para themes
- [ ] Desarrollar theme base para cada CMS
- [ ] Documentar desarrollo de themes
- [ ] Plugin API para extensibilidad

**Entregables**:
- Themes base
- API de extensibilidad
- Documentación de themes

### FASE 10: Documentación Final y Capacitación (Semana 20)

**Objetivo**: Completar documentación y preparar equipo

**Tareas**:
- [ ] Video tutorials
- [ ] Documentación de troubleshooting expandida
- [ ] FAQs
- [ ] Guía de contribución refinada
- [ ] Presentación del proyecto

**Entregables**:
- Documentación completa
- Materiales de capacitación
- Proyecto finalizado

---

## 8. REFERENCIAS Y RECURSOS

### 8.1 Documentación Oficial de CMS/LMS

#### Moodle
- **Sitio oficial**: https://moodle.org/
- **Developer docs**: https://moodledev.io/
- **API reference**: https://moodledev.io/docs/apis
- **Coding style**: https://moodledev.io/general/development/policies/codingstyle
- **Plugin development**: https://moodledev.io/docs/guides
- **Docker oficial**: https://github.com/moodlehq/moodle-docker

#### Canvas LMS
- **Sitio oficial**: https://www.instructure.com/canvas
- **API docs**: https://canvas.instructure.com/doc/api/
- **LTI documentation**: https://canvas.instructure.com/doc/api/file.tools_intro.html
- **Developer key**: https://canvas.instructure.com/doc/api/file.developer_keys.html
- **Docker Community**: https://github.com/ahamana/canvas-lms-docker

#### WordPress
- **Sitio oficial**: https://wordpress.org/
- **Developer handbook**: https://developer.wordpress.org/
- **Plugin handbook**: https://developer.wordpress.org/plugins/
- **Coding standards**: https://developer.wordpress.org/coding-standards/
- **REST API**: https://developer.wordpress.org/rest-api/
- **Docker oficial**: https://hub.docker.com/_/wordpress

#### Drupal
- **Sitio oficial**: https://www.drupal.org/
- **Developer docs**: https://www.drupal.org/docs/develop
- **Module development**: https://www.drupal.org/docs/creating-modules
- **Coding standards**: https://www.drupal.org/docs/develop/standards
- **API reference**: https://api.drupal.org/api/drupal
- **Docker oficial**: https://hub.docker.com/_/drupal

### 8.2 Docker y Contenedores

- **Docker Compose Watch**: https://docs.docker.com/compose/how-tos/file-watch/
- **Bind Mounts**: https://docs.docker.com/engine/storage/bind-mounts
- **Multi-stage builds**: https://docs.docker.com/build/building/multi-stage/
- **Health checks**: https://docs.docker.com/engine/reference/builder/#healthcheck
- **Docker best practices**: https://docs.docker.com/develop/dev-best-practices/

### 8.3 Claude Code

- **Documentación oficial**: https://code.claude.com/docs/
- **Memory (CLAUDE.md)**: https://code.claude.com/docs/en/memory.md
- **Hooks Guide**: https://code.claude.com/docs/en/hooks-guide.md
- **Skills**: https://code.claude.com/docs/en/skills.md
- **Plugins**: https://code.claude.com/docs/en/plugins.md
- **Common workflows**: https://code.claude.com/docs/en/common-workflows.md

### 8.4 Testing

- **PHPUnit**: https://phpunit.de/documentation.html
- **Jest**: https://jestjs.io/docs/getting-started
- **Pytest**: https://docs.pytest.org/
- **Testing best practices**: https://testingjavascript.com/

### 8.5 API y Autenticación

- **JWT**: https://jwt.io/introduction
- **OAuth 2.0**: https://oauth.net/2/
- **OpenAPI/Swagger**: https://swagger.io/specification/
- **REST API Design**: https://restfulapi.net/

### 8.6 Seguridad

- **OWASP Top 10**: https://owasp.org/www-project-top-ten/
- **Security headers**: https://securityheaders.com/
- **SQL Injection Prevention**: https://cheatsheetseries.owasp.org/cheatsheets/SQL_Injection_Prevention_Cheat_Sheet.html
- **CSRF Prevention**: https://cheatsheetseries.owasp.org/cheatsheets/Cross-Site_Request_Forgery_Prevention_Cheat_Sheet.html

### 8.7 Herramientas

- **Adminer** (DB admin): https://www.adminer.org/
- **Portainer** (Docker management): https://www.portainer.io/
- **Prometheus** (Monitoring): https://prometheus.io/
- **Grafana** (Dashboards): https://grafana.com/
- **GitHub Actions** (CI/CD): https://github.com/features/actions

---

## APÉNDICES

### A. Comandos Útiles de Docker

```bash
# Ver estado de servicios
docker compose ps

# Logs en tiempo real
docker compose logs -f [service]

# Ejecutar comando en container
docker compose exec <service> <command>

# Reiniciar servicio específico
docker compose restart <service>

# Reconstruir imagen
docker compose build <service>

# Detener todo
docker compose down

# Detener y eliminar volúmenes (CUIDADO: borra datos)
docker compose down -v

# Acceder a shell del container
docker compose exec <service> bash

# Ver uso de recursos
docker stats

# Limpiar contenedores detenidos
docker container prune

# Limpiar imágenes sin usar
docker image prune -a
```

### B. Troubleshooting Común

#### Hot Reload no Funciona

**Síntomas**: Cambios en código no se reflejan en el container

**Solución**:
1. Verificar que `docker compose watch` está corriendo
2. Revisar configuración de `develop.watch` en docker-compose.yml
3. Verificar permisos de archivos:
   ```bash
   ls -la plugins/<cms>/<plugin>
   ```
4. Revisar logs del servicio:
   ```bash
   docker compose logs -f <service>
   ```

#### Container No Inicia

**Síntomas**: Service en estado "Exit" o "Restarting"

**Solución**:
1. Ver logs:
   ```bash
   docker compose logs <service>
   ```
2. Verificar health check:
   ```bash
   docker compose ps
   ```
3. Revisar variables de entorno en .env
4. Verificar dependencias (depends_on):
   ```bash
   docker compose ps postgres redis
   ```

#### Base de Datos No Conecta

**Síntomas**: Errores de conexión a PostgreSQL

**Solución**:
1. Verificar que PostgreSQL está healthy:
   ```bash
   docker compose ps postgres
   ```
2. Test de conectividad desde container:
   ```bash
   docker compose exec moodle ping postgres
   ```
3. Verificar credenciales en .env
4. Revisar logs de PostgreSQL:
   ```bash
   docker compose logs postgres
   ```

#### Plugin No Aparece en CMS

**Síntomas**: Plugin desarrollado no es visible en CMS

**Solución Moodle**:
```bash
# Purgar cache
docker compose exec moodle php admin/cli/purge_caches.php

# Verificar permisos
docker compose exec moodle ls -la /var/www/html/local

# Reinstalar plugin
# Ir a http://moodle.local/admin/index.php
```

**Solución WordPress**:
```bash
# Listar plugins
docker compose exec wordpress wp plugin list

# Activar plugin
docker compose exec wordpress wp plugin activate xms-<name>
```

**Solución Drupal**:
```bash
# Rebuil cache
docker compose exec drupal drush cr

# Habilitar módulo
docker compose exec drupal drush en xms_<name>
```

### C. Checklist de Pre-commit

Antes de hacer commit, verificar:

- [ ] Código formateado (`npm run lint:fix`)
- [ ] Tests pasan (`npm run test`)
- [ ] Coverage ≥70% para nuevo código
- [ ] Documentación actualizada (README, API.md si aplica)
- [ ] Sin credenciales hardcodeadas
- [ ] Variables sensibles en .env
- [ ] Commit message sigue formato Conventional Commits
- [ ] Sin archivos innecesarios (node_modules, .env, etc.)

```bash
# Ejecutar antes de commit
npm run lint:fix
npm run test
git status  # Revisar archivos staged
git diff --staged  # Revisar cambios
```

### D. Glosario

| Término | Definición |
|---------|------------|
| **CMS** | Content Management System (ej. WordPress, Drupal) |
| **LMS** | Learning Management System (ej. Moodle, Canvas) |
| **Hot Reload** | Actualización automática de código sin reiniciar servicio |
| **Watch Mode** | Modo de Docker Compose que monitorea cambios en archivos |
| **Bind Mount** | Montaje de directorio del host en container |
| **Volume** | Almacenamiento persistente de Docker |
| **Health Check** | Verificación automática de estado de servicio |
| **Event Handler** | Función que responde a eventos del sistema |
| **Scheduled Task** | Tarea que se ejecuta periódicamente (cron-like) |
| **PHPUnit** | Framework de testing para PHP |
| **Jest** | Framework de testing para JavaScript |
| **LTI** | Learning Tools Interoperability (estándar para integrar herramientas) |
| **JWT** | JSON Web Token (formato de autenticación) |
| **Bearer Token** | Token de acceso incluido en header Authorization |
| **Rate Limiting** | Límite de requests por unidad de tiempo |
| **CRUD** | Create, Read, Update, Delete |
| **API Gateway** | Punto único de entrada para APIs |
| **Middleware** | Función intermedia en pipeline de request/response |

---

## CONCLUSIÓN

Este plan maestro establece las bases para un proyecto robusto y escalable de desarrollo multi-CMS/LMS usando Docker con hot reload y optimizado para Claude Code.

### Principios Clave

1. **Respeto a Convenciones Nativas**: Cada CMS tiene sus propias reglas, y las seguimos
2. **Documentación como Ciudadano de Primera Clase**: Tan importante como el código
3. **Automatización Inteligente**: Claude Code + hooks + skills para DX superior
4. **Hot Reload Primero**: Feedback loop inmediato para desarrollo ágil
5. **Seguridad desde el Inicio**: No como adición posterior
6. **Tests como Requisito**: No opcional, parte integral
7. **Modularidad**: Plugins autocontenidos, servicios compartidos
8. **Escalabilidad**: Fácil agregar nuevos CMS o plugins

### Próximos Pasos Inmediatos

1. Revisar y aprobar este plan
2. Ejecutar Fase 0 (Preparación)
3. Iniciar Fase 1 (Moodle piloto)

### Métricas de Éxito

- ✅ Hot reload funcional en los 4 CMS (< 2s latency)
- ✅ Coverage de tests ≥ 80% global
- ✅ Documentación completa para cada componente
- ✅ Claude Code puede navegar y trabajar eficientemente
- ✅ Tiempo de onboarding de nuevo desarrollador < 1 día
- ✅ Deployment automatizado con CI/CD
- ✅ Zero security vulnerabilities críticas

---

**Versión**: 1.0.0
**Última actualización**: 2026-01-03
**Mantenedores**: XMS Development Team
**Licencia**: [To be determined]

---

*Este documento es vivo y debe actualizarse conforme el proyecto evoluciona.*
