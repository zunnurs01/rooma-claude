# Claude Tools Checklist

Tracks which roadmap.sh domains have been built as Claude tools.
Use `/new-book` to start each new domain.

---

## Best Practices (highest signal-to-noise for Claude tools)

- [ ] **API Security** — `apisec-` — auth, threats, rate limiting, CORS
- [ ] **Backend Performance** — `perf-` — caching, DB optimization, async patterns
- [ ] **Code Review** — `review-` — review process, feedback quality, checklists
- [ ] **AWS** — `aws-` — cloud architecture, IAM, cost, reliability
- [ ] **Frontend Performance** — `fperf-` — rendering, bundling, caching, web vitals

---

## Skill-Based Roadmaps

### Architecture & Design
- [x] **API Design** — `api-` — ✅ Book 1 complete
- [x] **Refactoring UI** — `ui-` — ✅ Book 3 complete (visual hierarchy, color, typography, polish)
- [x] **Evolutionary Architecture** — `evo-` — ✅ Book 4 complete (fitness functions, coupling, incremental change)
- [ ] **System Design** — `sys-` — scalability, patterns, trade-offs
- [ ] **Design and Architecture** — `arch-` — principles, patterns, clean architecture
- [ ] **Software Architect** — `sa-` — decision-making, documentation, governance
- [ ] **Prompt Engineering** — `prompt-` — LLM patterns, context, output control

### Core Engineering
- [ ] **Computer Science** — `cs-` — fundamentals, complexity, theory
- [ ] **Data Structures & Algorithms** — `dsa-` — problem-solving patterns
- [x] **Git and GitHub** — `git-` — ✅ Book 6 complete (branching, history, remotes, internals, customization)

### Backend
- [ ] **Backend** — `be-` — APIs, auth, databases, caching, queues
- [ ] **Node.js** — `node-` — runtime patterns, streams, performance
- [ ] **Python** — `py-` — idioms, async, packaging
- [ ] **Go** — `go-` — concurrency, idioms, tooling
- [ ] **Rust** — `rust-` — ownership, async, systems patterns
- [ ] **Java** — `java-` — JVM, concurrency, Spring ecosystem
- [ ] **PostgreSQL** — `pg-` — schema design, indexing, queries
- [ ] **Redis** — `redis-` — data structures, caching, pub/sub
- [ ] **GraphQL** — `gql-` — schema design, resolvers, N+1
- [ ] **Docker** — `docker-` — images, compose, networking
- [ ] **Kubernetes** — `k8s-` — workloads, networking, scaling

### Frontend
- [ ] **Frontend** — `fe-` — rendering, state, performance
- [ ] **JavaScript** — `js-` — language patterns, async, modules
- [ ] **TypeScript** — `ts-` — types, generics, configuration
- [x] **React** — `react-` — ✅ Book 2 complete
- [ ] **Next.js** — `next-` — routing, rendering, deployment
- [ ] **Vue** — `vue-` — composition API, reactivity
- [ ] **Angular** — `ng-` — modules, DI, RxJS
- [ ] **Design System** — `ds-` — tokens, components, documentation

### DevOps & Cloud
- [ ] **DevOps** — `devops-` — CI/CD, IaC, monitoring, SRE
- [x] **DevSecOps** — `dso-` — ✅ Book 5 complete (shift-left security, pipeline hardening, secrets, threat modeling)
- [ ] **AWS** — `aws-` — services, architecture, cost
- [ ] **Terraform** — `tf-` — IaC patterns, state, modules
- [ ] **Linux** — `linux-` — shell, processes, networking

### Data & AI
- [ ] **AI Engineer** — `ai-` — LLM integration, RAG, agents
- [ ] **AI Agents** — `agent-` — planning, tools, memory, orchestration
- [ ] **Data Engineer** — `de-` — pipelines, warehousing, quality
- [ ] **SQL** — `sql-` — queries, optimization, modeling
- [ ] **MongoDB** — `mongo-` — document modeling, aggregation

---

## Role-Based Roadmaps

- [ ] **Full Stack** — `fs-` — integration patterns, deployment, architecture
- [ ] **QA** — `qa-` — testing strategy, automation, coverage
- [ ] **Cyber Security** — `sec-` — threat modeling, OWASP, hardening
- [ ] **Engineering Manager** — `em-` — team processes, technical direction
- [ ] **Product Manager** — `pm-` — discovery, roadmapping, metrics
- [ ] **UX Design** — `ux-` — research, prototyping, accessibility

---

## Notes

- Start with **Best Practices** section — most focused, cleanest boundaries
- After API Design, natural next: **System Design** → **Backend Performance** → **Code Review**
- Prefix must be unique and not a substring of another (e.g., avoid `api` if `api-` exists)
- Say `new book: [domain] [prefix]` to start any item above
- **Start a new session after each book completes** — context accumulates across a book's tool-creation steps and will drain tokens quickly in the next book. A fresh session resets the context window at zero cost.
