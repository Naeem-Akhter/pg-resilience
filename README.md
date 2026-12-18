# pg-resilience

Chaos and consistency testing for PostgreSQL high availability and multi-master replication on Kubernetes, provisioned with Terraform.

## Status

Work in progress, a learning project. Current milestone: **M0, infrastructure skeleton**.

## What it is

`pg-resilience` builds a reproducible Kubernetes environment with Terraform, runs PostgreSQL on it with CloudNativePG (and later pgEdge Spock multi-master), and then breaks it on purpose: killed primaries, network partitions, full disks, conflicting writes. A pytest harness checks what matters after each fault: no acknowledged write lost, failover within target time, and all nodes converged to the same data. Results are reported as SLO pass/fail in CI.

## Roadmap

| Milestone | Scope | Status |
|---|---|---|
| M0 | Terraform builds kind + CloudNativePG + Prometheus; CI provisions, checks and tears down on every PR | In progress |
| M1 | pytest harness: primary failover, failover time, zero data loss check | Planned |
| M2 | 3-node pgEdge Spock: partitions, node loss, conflicting writes, DDL; convergence check | Planned |
| M3 | SLO pass/fail reports; one short-lived AWS run via GitHub OIDC | Planned |
| M4 | Write-up of findings | Planned |

## Layout

```
.
├── .github/workflows/        CI pipelines
├── deploy/cnpg/              PostgreSQL cluster manifests
├── docs/                     architecture, decisions, runbooks
├── harness/                  pytest fault and consistency tests (M1)
└── infra/
    ├── envs/local/           local environment (kind)
    └── modules/
        ├── kind-cluster/     Kubernetes cluster
        ├── cnpg-operator/    CloudNativePG operator
        └── observability/    Prometheus and Grafana
```

## Tested with

| Tool | Version |
|---|---|
| Terraform | 1.17.3 |
| kind | 0.33.0 |
| Kubernetes (kind node image) | 1.37.0 |
| kubectl | 1.38.0 |
| Helm | 4.3.3 |
| CloudNativePG kubectl plugin | 1.31.0 |
| TFLint | 0.66.0 |
| Trivy | 0.77.0 |
| psql | 19.0 |
| Container engine | OrbStack (Docker 29.8.2), macOS arm64 |

## License

MIT