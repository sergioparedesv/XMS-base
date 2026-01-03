# XMS Base - Multi-CMS/LMS Development Platform

> Plataforma unificada para desarrollo de plugins y themes para múltiples sistemas CMS/LMS usando Docker con hot reload.

## Estado del Proyecto

**Versión**: 0.1.0 (Phase 0 - Initial Setup)
**Estado**: En construcción

## Visión General

XMS Base es una plataforma de desarrollo que permite trabajar simultáneamente con múltiples sistemas de gestión de contenido (CMS) y aprendizaje (LMS), facilitando:

- Desarrollo de plugins respetando convenciones nativas de cada sistema
- Entorno Docker con hot reload para feedback inmediato
- Servicios compartidos para funcionalidad común
- Documentación optimizada para Claude Code
- Testing automatizado y CI/CD

## Sistemas Objetivo

| Sistema | Tipo | Versión | Estado |
|---------|------|---------|--------|
| Moodle | LMS | 4.3+ | Planeado |
| Canvas LMS | LMS | Latest | Planeado |
| WordPress | CMS | 6.4+ | Planeado |
| Drupal | CMS | 10.x | Planeado |

## Stack Tecnológico

```yaml
Contenedores:
  - Docker Engine 24+
  - Docker Compose 2.22+ (con watch mode)

Lenguajes:
  - PHP 8.1+ (Moodle, WordPress, Drupal)
  - Ruby 3.x (Canvas LMS)
  - JavaScript/TypeScript (Frontend, servicios)
  - Python 3.9+ (Scripts, utilidades)

Bases de Datos:
  - PostgreSQL 15+
  - Redis 7+

Herramientas:
  - Claude Code (AI development assistant)
  - Git (control de versiones)
  - PHPUnit, Jest, Pytest (testing)
```

## Quick Start

### Prerequisitos

- Docker Engine 24+ y Docker Compose 2.22+
- Git
- Node.js 18+ (para scripts locales)
- Python 3.9+ (para utilidades)

### Instalación

```bash
# 1. Clonar repositorio
git clone <repo-url>
cd XMS

# 2. Configurar entorno
cp .env.example .env
# Editar .env con tus configuraciones

# 3. Iniciar servicios (cuando Docker esté configurado)
docker compose watch

# 4. Acceder a los sistemas
# Moodle: http://moodle.local
# Canvas: http://canvas.local
# WordPress: http://wordpress.local
# Drupal: http://drupal.local
```

## Estructura del Proyecto

```
XMS/
├── .claude/                 # Configuración Claude Code
│   ├── CLAUDE.md           # Memoria del proyecto
│   ├── settings.json       # Hooks y preferencias
│   ├── rules/              # Reglas por contexto
│   └── hooks/              # Scripts de automatización
├── docker/                 # Configuraciones Docker
├── plugins/                # Plugins por CMS/LMS
│   ├── moodle/
│   ├── canvas/
│   ├── wordpress/
│   └── drupal/
├── services/               # Servicios compartidos
├── themes/                 # Themes/templates
├── scripts/                # Scripts de utilidad
├── tests/                  # Tests de integración
├── docs/                   # Documentación
├── PLAN_MAESTRO.md        # Plan completo del proyecto
└── README.md              # Este archivo
```

## Documentación

### Documentos Clave

- **[PLAN_MAESTRO.md](PLAN_MAESTRO.md)**: Plan completo con arquitectura, convenciones, y roadmap detallado
- **[CONTRIBUTING.md](CONTRIBUTING.md)**: Guía de contribución (por crear)
- **[.claude/CLAUDE.md](.claude/CLAUDE.md)**: Contexto para Claude Code

### Guías (Por Crear)

- `docs/guides/QUICK_START.md`: Guía de inicio rápido
- `docs/guides/DOCKER_GUIDE.md`: Guía de Docker y hot reload
- `docs/guides/PLUGIN_DEVELOPMENT.md`: Desarrollo de plugins
- `docs/api/API_REFERENCE.md`: Referencia de API
- `docs/troubleshooting/COMMON_ISSUES.md`: Solución de problemas

## Desarrollo

### Comandos Docker

```bash
# Iniciar con hot reload
docker compose watch

# Ver logs
docker compose logs -f [service]

# Reiniciar servicio
docker compose restart [service]

# Ejecutar comando en container
docker compose exec [service] [command]

# Detener todo
docker compose down
```

### Testing

```bash
# Ejecutar todos los tests (cuando esté implementado)
npm run test:all

# Tests con coverage
npm run test:coverage

# Tests específicos por CMS
npm run test:moodle
npm run test:canvas
npm run test:wordpress
npm run test:drupal
```

### Linting y Formato

```bash
# Verificar código
npm run lint

# Auto-fix
npm run lint:fix
```

## Desarrollo con Claude Code

Este proyecto está optimizado para Claude Code:

- **Contexto del proyecto**: Ver `.claude/CLAUDE.md`
- **Reglas específicas**: Ver `.claude/rules/`
- **Hooks automáticos**: Formateo, validación, setup de entorno
- **Skills disponibles** (por implementar):
  - `/plugin-generator` - Generar scaffold de plugin
  - `/docker-init` - Inicializar CMS en Docker
  - `/api-docs-gen` - Generar docs de API

## Roadmap

### Fase 0: Preparación (Actual)
- [ ] Configurar Docker Compose con watch mode
- [ ] Crear templates de documentación
- [ ] Implementar hooks de Claude Code
- [ ] Establecer convenciones base

### Fase 1: Moodle Pilot (Próximo)
- [ ] Setup Moodle en Docker
- [ ] Desarrollar plugin piloto (xms_sync)
- [ ] Documentar patrón de desarrollo Moodle
- [ ] Tests completos

### Fases 2-10
Ver [PLAN_MAESTRO.md](PLAN_MAESTRO.md) para roadmap completo.

## Convenciones

### Commits

Seguimos Conventional Commits:

```
<type>(<scope>): <subject>

<body>

<footer>
```

**Types**: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`, `sec`

**Example**:
```
feat(moodle-sync): add user synchronization endpoint

Implements REST API for bi-directional user sync between
Moodle and central authentication system.

Closes #123
```

### Branches

- `main`: Código estable en producción
- `develop`: Integración continua
- `feature/cms-feature-name`: Nuevas características
- `fix/issue-description`: Correcciones de bugs
- `docs/what-docs`: Actualizaciones de documentación

### Testing

- **Cobertura mínima**: 70%
- **Features nuevos**: 80%
- **Rutas críticas**: 90%

### Seguridad

- Sin credenciales hardcodeadas
- Variables sensibles en `.env`
- Autenticación en endpoints protegidos
- Validación de inputs
- Queries parametrizadas

## Contributing

Ver [CONTRIBUTING.md](CONTRIBUTING.md) (por crear) para guías detalladas.

### Quick Contribution Workflow

1. Fork y clonar el repositorio
2. Crear branch: `git checkout -b feature/my-feature`
3. Desarrollar con hot reload: `docker compose watch`
4. Agregar tests
5. Verificar linting: `npm run lint:fix`
6. Commit con mensaje descriptivo
7. Push y crear Pull Request

## Troubleshooting

### Hot Reload No Funciona

```bash
# Verificar que watch está corriendo
docker compose ps

# Ver logs
docker compose logs -f [service]

# Reiniciar watch
docker compose down
docker compose watch
```

### Container No Inicia

```bash
# Ver logs detallados
docker compose logs [service]

# Verificar health checks
docker compose ps

# Reconstruir imagen
docker compose build [service]
```

### Más Problemas

Ver documentación completa en `docs/troubleshooting/COMMON_ISSUES.md` (por crear)

## Recursos

### Documentación Oficial CMS/LMS
- [Moodle Developer Docs](https://moodledev.io/)
- [Canvas API Docs](https://canvas.instructure.com/doc/api/)
- [WordPress Developer Handbook](https://developer.wordpress.org/)
- [Drupal Developer Docs](https://www.drupal.org/docs/develop)

### Docker
- [Docker Compose Watch](https://docs.docker.com/compose/how-tos/file-watch/)
- [Docker Best Practices](https://docs.docker.com/develop/dev-best-practices/)

### Claude Code
- [Claude Code Documentation](https://code.claude.com/docs/)

## License

[To be determined]

## Contacto

- **Documentación**: Ver `docs/`
- **Issues**: GitHub Issues
- **Discusiones**: GitHub Discussions

---

**Versión**: 0.1.0
**Última actualización**: 2026-01-03
**Estado**: Fase 0 - Initial Setup

Para más información, consulta [PLAN_MAESTRO.md](PLAN_MAESTRO.md)
