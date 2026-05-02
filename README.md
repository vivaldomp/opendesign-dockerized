# Open Design Dockerized 🚀

Containerized version of [Open Design](https://github.com/nexu-io/open-design) with [GitHub Copilot CLI](https://github.com/github/copilot-cli) integration.

![Open Design Preview](images/opencode03.png)

## 🌟 Overview

This project provides a ready-to-use Docker environment for **Open Design**, a powerful tool for generating prototypes, decks, and design systems using AI agents. By containerizing it, we simplify the installation of its complex environment (Node 24, pnpm 10, native dependencies) and integrate **GitHub Copilot CLI** as a first-class local agent.

### 🤖 GitHub Copilot CLI Integration
This setup bundles the GitHub Copilot CLI, allowing Open Design to use it as a local agent "brain".
*   **Agentic Harness:** Use the same power behind GitHub's coding agent directly in your generated artifacts.
*   **Local Execution:** The container automatically detects and configures the `copilot` binary.

## 📦 Container Customizations

To make Open Design work seamlessly inside Docker, we implemented several key adjustments:

1.  **Network Binding Workaround:** By default, Open Design binds to `127.0.0.1`. Our custom `entrypoint.sh` dynamically patches the source code to bind to `0.0.0.0`, enabling access from your host machine.
2.  **Native Build Tools:** Included `python3`, `make`, and `g++` to satisfy `better-sqlite3` and other native dependency compilations.
3.  **Persistence:** Configured Docker volumes to persist your `.od` data (SQLite databases and generated artifacts) across container restarts.

## 🚀 Quick Start

### 1. Prerequisites

*   Docker and Docker Compose installed.
*   A [GitHub Personal Access Token (PAT)](https://github.com/github/copilot-cli/tree/main#authenticate-with-a-personal-access-token-pat) with `Copilot Requests` permission.

### 2. Setup Environment

Clone this repository and create your `.env` file:

```bash
git clone https://github.com/vivaldomp/opendesign-dockerized
cd opendesign-dockerized
cp .env.sample .env
```

Edit `.env` and paste your `GITHUB_TOKEN`.

### 3. Run

```bash
docker compose up --build
```

Access the web interface at: **[http://localhost:5175](http://localhost:5175)**

## ⚙️ Environment Variables

| Variable | Description | Required |
| :--- | :--- | :--- |
| `GITHUB_TOKEN` | Your GitHub PAT for Copilot CLI authentication. | Yes |

## 🤝 Credits

*   **Open Design:** Created by [nexu-io](https://github.com/nexu-io/open-design).
*   **GitHub Copilot CLI:** Created by [GitHub](https://github.com/github/copilot-cli).

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
