## PlanetScale + Render Deployment

### 1. Set up PlanetScale (MySQL)
1. Install the PlanetScale CLI and authenticate:
   ```bash
   brew install planetscale/tap/pscale
   pscale auth login
   ```
2. Create the production database and deploy branch:
   ```bash
   pscale database create service-providers
   pscale branch create service-providers main
   pscale deploy-request create service-providers main
   pscale deploy-request deploy service-providers <deploy-request-number>
   ```
3. Create a password that Render will use (write down the outputs):
   ```bash
   pscale password create service-providers main render-deploy
   ```
   Record the resulting `HOST`, `USERNAME`, `PASSWORD`, and `DATABASE` values—these map to the Rails env vars `DB_HOST`, `DB_USERNAME`, `DB_PASSWORD`, and `DB_NAME`.

### 2. Configure Render
1. Commit and push the latest code (including `render.yaml`).
2. In the Render dashboard choose **Blueprint Deploy** → point to this repo → select the `render.yaml`.
3. During setup, add the following environment variables to the web service:
   - `RAILS_MASTER_KEY` – value from `config/master.key`
   - `DB_HOST`, `DB_USERNAME`, `DB_PASSWORD`, `DB_NAME` – values from the PlanetScale password
   - `DB_PORT` – `3306` (already defaulted in `render.yaml`)
4. Render runs `bundle exec rails assets:precompile` at build time, `bundle exec rails db:migrate` after each deploy, and boots the server with `bundle exec rails server -b 0.0.0.0 -p $PORT`.

### 3. DNS and HTTPS
1. After the first successful deploy, add your custom domain inside the Render service.
2. Create the DNS `A`/`CNAME` records that Render provides.
3. Render provisions and renews the TLS certificate automatically once DNS propagates.

### 4. Ongoing operations
- Run `pscale deploy-request create ...` whenever migrations change to keep PlanetScale up to date.
- To load seed data in production, run `render jobs create` with `bundle exec rails db:seed` or trigger via the Render shell.
- Monitor logs from the Render dashboard; scale up the plan if you outgrow the free tier.

