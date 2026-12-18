# Templates

One markdown template for each document the standard defines, used by the skills and by people writing the documents by hand.

## Requirements

### Requirement: A Template for Each Document Type

The repository SHALL provide a template in `templates/` for each document the standard defines: `prd.md`, `design.md`, `spec-changes.md`, `capability.md`, `product-overview.md`, `architecture-overview.md`, `decision.md`, `pull-request.md` for a story PR's description, and `agents-section.md` for the documentation section of `AGENTS.md`.

#### Scenario: Starting a new capability spec

- **Given** a repository that follows the standard
- **When** someone writes a spec for a new capability
- **Then** they copy `templates/capability.md`, and its headings match the requirement and scenario format in STANDARD.md's Capability specs section

### Requirement: Templates Match the Standard

Each template SHALL use the headings and formats the standard defines for its document. When the standard changes a format, the matching template SHALL change in the same PR.

#### Scenario: Mechanical spec-change entries

- **Given** `templates/spec-changes.md`
- **When** it is filled in
- **Then** each entry is headed `### ADDED|MODIFIED|REMOVED Requirement: <Name>` or `### RENAMED Requirement: <Old> → <New>`, under a `## capabilities/<name>.md` heading
