# Shopping Cart

The existing Next.js storefront is backed by a separate Serverpod 4.2 service and PostgreSQL. The React UI and Tailwind styling remain in place; product, cart, and order data are served over JSON REST routes.

## Requirements

- Node.js and npm
- Flutter SDK with bundled Dart SDK `3.13.3` or later (required by the Serverpod CLI; this project does not create or use a Flutter app)
- Serverpod CLI `4.2.0`

Serverpod manages an embedded PostgreSQL instance for local development and tests. Production should use an external PostgreSQL 16+ instance.

## Run locally

1. In `server/`, install dependencies and generate the Serverpod protocol:

   ```powershell
   cd server
   dart pub get
   dart install serverpod_cli
   Copy-Item config/passwords.example.yaml config/passwords.yaml
   serverpod generate
   serverpod create-migration --tag initial
   ```

   Replace the placeholder password values in `config/passwords.yaml` with locally generated values. This file is ignored by Git.

2. Start the Serverpod server and its development PostgreSQL database:

   ```powershell
   serverpod start --no-flutter
   ```

   The REST API listens on `http://localhost:8082/api/v1`.

3. In another terminal, at the project root, configure the frontend URL and run Next.js:

   ```powershell
   Copy-Item .env.example .env.local
   npm install
   npm run dev
   ```

   Open `http://localhost:3000`.

The product catalog is seeded into PostgreSQL when the API is first called. Cart and order records are associated with a random browser-local cart ID; clearing that browser's local storage loses access to its anonymous history.

## GitHub Actions and Serverpod Cloud

The [Serverpod Cloud workflow](./.github/workflows/serverpod-cloud.yml) builds the Next.js static export on an Ubuntu runner, copies it into `server/assets/web`, and analyzes and compiles the Serverpod backend. Pushes and pull requests run validation only. Deployment is available only through `workflow_dispatch` with the `deploy` input explicitly set to `true`; the workflow first previews the Cloud package and checks that the web assets are included. Configure the `serverpod-cloud` GitHub environment with required reviewers if a second approval is desired.

Before deploying:

1. Create the Serverpod Cloud project and enable its managed database. Copy its exact **Project ID** from the console; do not assume the display name is the ID.
2. In GitHub **Settings → Secrets and variables → Actions**, add:
   - Repository secret `SERVERPOD_CLOUD_TOKEN`, created from the Serverpod Cloud console's account **Security → Create token** page. The token is only shown once.
   - Repository variable `SERVERPOD_CLOUD_PROJECT_ID`, set to the exact Project ID copied from the Cloud console. This ID is not a secret.
3. When manually dispatched with `deploy=true`, the workflow runs `serverpod cloud project link "$SERVERPOD_CLOUD_PROJECT_ID"` from `server/`. This creates `server/scloud.yaml` and `server/.scloudignore` on the hosted runner, then previews the package before the official Cloud deploy action. Neither file needs to be committed for this workflow because the action also receives `project_id` and `project_dir`.
4. Configure the `serverpod-cloud` GitHub environment with required reviewers if a second approval is desired. Keep database passwords and local `server/config/passwords.yaml` out of Git; configure runtime secrets in Serverpod Cloud.

The Serverpod CLI and Dart SDK are installed only on the hosted runner; no local Flutter or Dart installation is needed for this workflow.

## REST endpoints

| Method | Path | Purpose |
| --- | --- | --- |
| `GET` | `/api/v1/products` | List products |
| `GET` | `/api/v1/products/:id` | Product details |
| `GET` | `/api/v1/cart?cartId=...` | Cart items and server-calculated total |
| `POST` | `/api/v1/cart/items` | Add `{ "cartId": "...", "productId": 1 }` |
| `PUT` | `/api/v1/cart/items/:id` | Set `{ "cartId": "...", "quantity": 2 }` |
| `DELETE` | `/api/v1/cart/items/:id?cartId=...` | Remove an item |
| `POST` | `/api/v1/orders` | Create an order from `{ "cartId": "..." }` |
| `GET` | `/api/v1/orders?cartId=...` | Read order history |

Development CORS allows `http://localhost:3000` and `http://127.0.0.1:3000`. Set `SHOPPING_CART_ALLOWED_ORIGINS` to a comma-separated origin allowlist when hosting the frontend elsewhere.

## Production database credentials

Do not put database passwords in source control or frontend environment variables. Configure the Serverpod runtime with `SERVERPOD_DATABASE_HOST`, `SERVERPOD_DATABASE_PORT`, `SERVERPOD_DATABASE_NAME`, `SERVERPOD_DATABASE_USER`, and `SERVERPOD_DATABASE_PASSWORD` using the deployment platform's secret manager. Set `NEXT_PUBLIC_SERVERPOD_API_URL` to the public Serverpod web-server URL ending in `/api/v1`.
