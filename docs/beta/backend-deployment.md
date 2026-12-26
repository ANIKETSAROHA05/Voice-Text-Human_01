# VTLai Backend Deployment Plan (BETA)

- HTTPS: terminate TLS at a managed reverse proxy/load balancer; HTTP redirect to HTTPS. Only HTTPS allowed for non-local.
- Database: managed PostgreSQL; automated daily backups + point-in-time recovery; restore test monthly.
- Secrets: in a secrets manager; never in Git/app.
- Rate limiting: login and correction endpoints.
- Cost estimate (OPEN): must be approved before any spend.

Estimated cost: OPEN — need region, instance sizes, backup/storage, and traffic assumptions. Do not deploy or spend without approval.

Disable free service: stop app backend URL setting / kill free tier process; app shows offline and corrections pause.
