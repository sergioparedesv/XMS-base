# XMS Base - Multi-CMS/LMS Development Platform

## Project Overview

This is a multi-system development environment for building plugins and themes across multiple CMS/LMS platforms using Docker containers with hot reload capabilities.

**Status**: Initial setup phase (Phase 0)

## Current Active Systems

Currently setting up infrastructure. Target systems:

1. **Moodle 4.3+** (PHP-based LMS) - Planned
2. **Canvas LMS** (Ruby/JS-based LMS) - Planned
3. **WordPress 6.4+** (PHP-based CMS) - Planned
4. **Drupal 10.x** (PHP-based CMS) - Planned

## Project Structure

```
XMS/
├── .claude/                 # Claude Code configuration
├── docker/                 # Docker configurations
├── plugins/                # CMS/LMS plugins (to be created)
├── services/               # Shared services (to be created)
├── themes/                 # Themes/templates (to be created)
├── docs/                   # Documentation
└── PLAN_MAESTRO.md        # Complete project plan
```

## Technology Stack

- **Containers**: Docker Compose with Watch mode (hot reload)
- **Databases**: PostgreSQL 15+, Redis 7+
- **Languages**: PHP 8.1+, JavaScript/TypeScript, Python 3.9+
- **Development**: Claude Code with custom hooks and skills

## Quick Commands

### Docker Operations
```bash
# Start all systems with hot reload
docker compose watch

# View logs
docker compose logs -f

# Stop everything
docker compose down
```

## Key Principles

1. **Respect Native Conventions**: Each CMS has its own coding standards
2. **Hot Reload First**: Immediate feedback during development
3. **Documentation as Code**: Comprehensive docs for every component
4. **Security by Default**: No hardcoded secrets, proper validation
5. **Test Coverage**: Minimum 70% coverage required

## Getting Started

1. **Read the Master Plan**: See `PLAN_MAESTRO.md` for complete architecture and implementation plan
2. **Configure Environment**: Copy `.env.example` to `.env` and fill in values
3. **Start Docker**: Run `docker compose watch` when infrastructure is ready
4. **Follow Phase 0**: Complete setup tasks from the master plan

## Documentation

- **Master Plan**: `PLAN_MAESTRO.md` - Complete project architecture and roadmap
- **Rules**: `.claude/rules/` - Path-specific coding conventions (to be created)
- **Guides**: `docs/` - Development guides (to be created)

## Development Focus

**Current Phase**: Phase 0 - Preparation

**Next Steps**:
1. Set up Docker infrastructure
2. Configure hot reload for each CMS
3. Create base documentation templates
4. Implement Claude Code hooks
5. Start Phase 1 - Moodle pilot plugin

## Contact & Resources

- **Master Plan**: See `PLAN_MAESTRO.md`
- **Claude Code Docs**: https://code.claude.com/docs/

---

Last updated: 2026-01-03
Version: 0.1.0 (Initial)
