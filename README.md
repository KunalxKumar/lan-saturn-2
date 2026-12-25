# LAN Saturn (`lan-saturn-2`)

Local-first Windows application for high-speed file sharing, real-time messaging, and multi-device collaboration over trusted Wi-Fi networks and mobile hotspots—without internet access or cloud relays.

![Python](https://img.shields.io/badge/Python-3.10+-3776AB)
![React](https://img.shields.io/badge/React-18-61DAFB)
![Encryption](https://img.shields.io/badge/AEAD-XChaCha20--Poly1305-10B981)
![License](https://img.shields.io/badge/License-MIT-green)

---

## Architecture

```mermaid
flowchart TB
  UI["React 18 + TypeScript UI (Vite 8, shadcn/ui, Zustand)"] <-->|"Encrypt / Decrypt (Argon2id + XChaCha20-Poly1305)"| CRYPTO["libsodium-wrappers-sumo"]
  UI <-->|"HTTP / Socket.IO (Port 5000)"| FLASK["Flask Backend (run.py / app/)"]
  FLASK -->|"UDP Broadcast Discovery (Port 5001)"| LAN["Trusted Local Network (Wi-Fi / Hotspot)"]
  FLASK -->|"Byte-Range Streaming & Confinement Checks"| FS["Shared Local Storage"]
```

---

## Key Capabilities

- **Peer Discovery & Lifecycle:** Versioned UDP broadcast discovery (`5001`) with persistent `device_id` UUIDs, heartbeat tracking, and IP-change deduplication.
- **Byte-Range File Transfers:** Direct local HTTP transfers with `Accept-Ranges: bytes` resumable streaming and path-traversal confinement (`is_safe_subpath`).
- **Real-Time Channels & Messaging:** Multi-channel chat and direct client messaging over Flask-SocketIO (`5000`).
- **Client-Side Cryptography:** End-to-end payload encryption using `libsodium-wrappers-sumo` (`Argon2id` key derivation + `XChaCha20-Poly1305` AEAD).
- **Modern Desktop UI:** React 18, TypeScript, Tailwind CSS v4, shadcn/ui (`components.json`), `@react-bits`, Zustand state management, and Tauri CLI packaging support.
- **Trust & Access Boundaries:** Discovery never grants authentication; localhost (`127.0.0.1`) holds loopback host administration while remote LAN peers require explicit session trust.

---

## Quick Start

### Windows One-Click Scripts
1. Run `install-lan-saturn.bat` to create `.venv` and install dependencies.
2. Run `start-lan-saturn.bat` to launch the server (`run.py`) and open `http://127.0.0.1:5000`.

### Developer Setup

```bash
git clone https://github.com/KunalxKumar/lan-saturn-2.git
cd lan-saturn-2

pip install -r requirements.txt
npm install

# Run Vite dev server (5173) + Flask/Socket.IO backend (5000) concurrently
npm run dev
```

### Testing & Benchmarks

```bash
# Python backend & security boundary tests
python -m pytest -v tests/

# Frontend & crypto lab unit tests (Vitest)
npm test
npm run test:crypto

# Local transfer benchmark
python benchmarks/transfer_benchmark.py --size 100MB
```

---

## Related Documentation

- [Architecture Audit & Specifications](docs/ARCHITECTURE_AUDIT.md)
- [Transfer Benchmarks Guide](docs/BENCHMARKS.md)
- [Security Policy](SECURITY.md)
- [Contributing Guidelines](CONTRIBUTING.md)
- [Changelog](CHANGELOG.md)

## License

Distributed under the [MIT License](LICENSE).
