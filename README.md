# sample-react-app

Standardized React Single-Page Application (SPA) baseline for Kognito's enterprise frontend architecture.

## 1. Overview & Business Context

`sample-react-app` serves as the reference implementation and production baseline for client-facing web applications within Kognito. Maintained by the **Software Engineering** department (`department_id: software-engineering`), it demonstrates best practices for component architecture, state management, UI token integration, accessibility compliance (WCAG 2.1 AA), and CI/CD automated testing.

## 2. Target Service Metadata

- **Service Name:** `sample-react-app`
- **Department Ownership:** `software-engineering`
- **Default Branch:** `master`
- **Primary Maintainer:** Mariam Disu (Senior Frontend Engineer)
- **Secondary Maintainer:** Paul Sony (Chief People Officer - Governance Co-Owner)

## 3. Technology Stack & Key Dependencies

- **Framework:** React 18+ / React DOM
- **Language:** JavaScript / ES2022 / TypeScript Support
- **Build & Packaging Tooling:** Webpack / Babel / Create React App Scripts
- **Styling & Design System:** CSS Modules / CSS Variables / Design System Tokens
- **Testing Harness:** Jest / React Testing Library / Web Vitals Telemetry

## 4. Quick Start & Developer Setup

### Prerequisites

- Node.js >= 18.x LTS
- npm >= 9.x

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/hkinc45/sample-react-app.git
   cd sample-react-app
   ```

2. Install dependencies:
   ```bash
   npm install
   ```

3. Start the local development server:
   ```bash
   npm start
   ```
   The application will be accessible at `http://localhost:3000`.

## 5. Available Scripts

In the project directory, you can run:

- `npm start`: Runs the app in development mode with live hot reloading.
- `npm test`: Launches the Jest test runner in interactive watch mode.
- `npm run build`: Bundles the app for production in the `build/` directory with optimized assets.
- `npm run eject`: Ejects default Create React App configurations (Irreversible).

## 6. Architecture & Directory Structure Overview

For detailed system topology, client-side rendering pipeline, and state management flow, refer to [docs/architecture.md](docs/architecture.md).

```
sample-react-app/
├── config/             # Custom build & Jest configuration scripts
├── docs/               # System documentation & architecture specs
│   └── architecture.md # Detailed frontend architectural specification
├── public/             # Static HTML assets & manifest files
├── scripts/            # Build & test execution scripts
├── src/                # Application source code
│   ├── App.js          # Main application component & layout
│   ├── App.test.js     # Component unit test suite
│   ├── index.js        # React DOM mounting entrypoint
│   └── setupTests.js   # Testing library configuration
├── package.json        # Manifest dependencies & npm scripts
└── README.md           # Repository documentation overview
```

## 7. Operational Escalations & SLA Routing

In accordance with the Kognito Service Ownership Charter (`SPEC-GOV-2026-01`):

- **Severity 1 (P1 - Production Down):** Contact Primary Maintainer (Mariam Disu) via Slack `#dept-software-engineering` / PagerDuty. Ack SLA: 15 mins.
- **Severity 2 / 3 (P2/P3 - Non-critical/Bug):** File ticket under `software-engineering` queue. Ack SLA: 1-4 hours.
