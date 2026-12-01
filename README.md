# Student Information System (SIS) - Docker + PostgreSQL + C++

A command-line Student Information System written in C++17. Student records
are stored in PostgreSQL; the application and the database run in two Docker
containers that are orchestrated with Bash scripts (no Docker Compose).

> System Programming term project (individual) - **work in progress**
> **Docker Hub:** https://hub.docker.com/r/YOUR-SCHOOL-USERNAME/sis-project-app (image published in Week 2)

## Planned architecture
- `sis-db`  - official PostgreSQL image, data in a named volume
- `sis-app` - C++ CLI (libpqxx) built from this repository's Dockerfile
- private Docker bridge network between them
- scripts: `start.sh`, `stop.sh`, `status.sh`, `reset.sh`, `push.sh`

## Roadmap
- [x] Week 1 – repository, project board, skeletons
- [ ] Week 2 – containers, network, volume, orchestration scripts
- [ ] Week 3 – CRUD, tests, CI, documentation

## Branching
`main` ← `develop` ← `feature/*`, all changes through Pull Requests.

## License
MIT
