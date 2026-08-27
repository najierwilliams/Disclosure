# Disclosure

Native iOS bootstrap for the Disclosure platform.

## Architecture (Initial Foundation)

This repository is organized to keep product areas and technical concerns separated:

```
Disclosure/
├── App/
├── Core/
│   ├── Models/
│   ├── Networking/
│   ├── Storage/
│   ├── Repositories/
│   ├── Services/
│   └── Utilities/
├── Features/
│   ├── Home/
│   ├── Explore/
│   ├── Reports/
│   ├── Cases/
│   ├── Evidence/
│   ├── Elevate/
│   └── Profile/
├── Resources/
└── Tests/
```

## Key Decisions

- **Swift + SwiftUI + MVVM foundation**
  - `App/` contains a scalable tab-based navigation shell (`Home`, `Explore`, `Report`, `Elevate`, `Profile`).
  - Each feature has an isolated view model for data loading and orchestration.

- **Repository-first data access**
  - `Core/Repositories/RepositoryProtocols.swift` defines:
    - `CaseRepository`
    - `ReportRepository`
    - `EvidenceRepository`
    - `ElevateRepository`
    - `UserRepository`
  - Mock implementations are provided to run and preview without backend dependencies.

- **Trust and verification model**
  - Models explicitly separate:
    - user claims
    - verified facts
    - expert analysis
    - AI-generated analysis
    - community speculation
    - unknown content
  - AI outputs are represented as AI-generated and not treated as established fact.

- **Privacy-aware report design**
  - `ReportLocation` supports precision levels (`precise`, `approximate`, `hidden`).
  - Reports support anonymous submission and publishing consent flags.

- **Extensible reporting and evidence**
  - `Report` includes strongly-typed baseline fields plus `additionalFields` for future expansion.
  - `Evidence` supports photos, videos, audio, documents, URLs, text, and generic attachments with provenance metadata.

- **Backend and AI readiness**
  - Networking/storage are isolated as protocols in `Core/Networking` and `Core/Storage`.
  - `AIAnalysisService` protocol defines a future-safe AI integration point.

## Mock Data

`Core/Repositories/MockData.swift` includes clearly labeled demo content for:

- sample cases
- reports
- evidence
- elevate activities
- profile data

The demo case language intentionally avoids unsupported extraterrestrial claims.

## Testing

Core tests live in `Tests/CoreTests` and validate mock repository behavior and AI-analysis labeling boundaries.

Run tests:

```bash
swift test
```

## Xcode Usage

- Open this repository in Xcode.
- Use `App/` + `Features/` sources as the app layer and `Core/` as the shared domain/data layer.
- Replace mock repositories with API-backed implementations when backend services are introduced.
