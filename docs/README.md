# ShopMate Documentation

Welcome to the ShopMate documentation suite. This hub provides navigation to all project documentation for developers, AI agents, and contributors.

## Quick Navigation

- **[Development Guidelines](development-guidelines.md)** - Coding standards, best practices, and onboarding checklist (Start here!)
- **[Tech Stack](tech-stack.md)** - Technology choices and rationale
- **[Product Requirements Document (PRD)](prd.md)** - Product vision, features, and user requirements
- **[Technical Requirements Document (TRD)](trd.md)** - System architecture and technical specifications
- **[Design Guide](design-guide.md)** - UI/UX guidelines and design principles
- **[Timeline & Phases](timeline-phases.md)** - Development timeline and progress tracking

## Document Hierarchy

```
docs/
├── README.md                    # This file - Navigation hub
├── development-guidelines.md    # Coding standards & AI agent reference
├── prd.md                      # Product vision & requirements
├── trd.md                      # Technical architecture
├── tech-stack.md               # Technology stack overview
├── timeline-phases.md          # Development timeline
└── design-guide.md             # UI/UX design guidelines
```

## Recommended Reading Order

### For New Developers
1. Development Guidelines
2. Tech Stack
3. PRD
4. Design Guide
5. TRD
6. Timeline & Phases

### For AI Agents
1. Development Guidelines (Critical)
2. Tech Stack
3. TRD
4. PRD (as needed for feature context)

### For Designers
1. Design Guide
2. PRD
3. Development Guidelines

## Last Updated

- **Documentation Suite Created**: 2026-05-23
- **Project Status**: Early Development Phase

## Key Project Context

- **Project Name**: ShopMate
- **Type**: Hyperlocal grocery delivery app
- **Target Market**: Kaduna, Nigeria
- **Primary Currency**: NGN (₦)
- **Architecture**: Feature-First Clean Architecture
- **State Management**: Riverpod 3.0+
- **Backend**: Firebase (Firestore, Auth, Cloud Functions)

## Cross-References

- See [GEMINI.md](../GEMINI.md) for project-specific instructions and persona
- See [pubspec.yaml](../pubspec.yaml) for dependency versions
- See [firebase.json](../firebase.json) for Firebase configuration

## Contributing to Documentation

When updating documentation:
1. Update the relevant document
2. Update the "Last Updated" timestamp in this README
3. Ensure cross-references remain accurate
4. Keep changes concise and focused
