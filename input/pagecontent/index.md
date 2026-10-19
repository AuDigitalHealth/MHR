> {% include active-development-boilerplate.md %}

### Introduction

Introduction .... TBD

### Intended audience

This implementation guide is aimed at software development teams, architects, designers and other technical personnel interested in implementing or consuming the My Health Record FHIR API services.

This implementation guide and related artefacts are technical in nature and the audience is expected to be familiar with the language of health data specifications and to have some familiarity with health information standards and specifications, such as FHIR.

### How to read this guide

This guide is divided into several pages which are listed at the top of each page in the menu bar.

- [Home](index.html): This page provides the introduction and scope for the implementation guide.
- [MHR Interfaces](mhr-interfaces.html): This page provides an overview of the My Health Record (MHR) interfaces.
  - [Upload interfaces](mofFhirGateway_upload.html): This page provides details on the upload interfaces for the MHR FHIR services.
  - [Discovery interfaces](mofFhirGateway_discovery.html): This page provides details on the discovery interfaces for the MHR FHIR services.
  - [Retrieval interfaces](mofFhirGateway_retrieval.html): This page provides details on the retrieval interfaces for the MHR FHIR services.
  - [Deletion interfaces](mofFhirGateway_deletion.html): This page provides details on the deletion interfaces for the MHR FHIR services.
- [Conformance](conformance.html): This page describes the set of rules to claim conformance to this guide including capability statements and actor definitions.
- [Guidance](guidance.html): This page provides implementation guidance and best practices for using the MHR FHIR IG.
- [Security and Privacy](security-and-privacy.html): This page provides Security requirements including TLS encryption standards, FHIR communications security, and privacy obligations for MHR implementations.
- [FHIR Artefacts](artifacts.html): These pages provide detailed descriptions and formal definitions for all the FHIR artefacts defined in this guide.
  - [Artifacts Summary](artifacts.html): This page provides a comprehensive summary of all FHIR artifacts defined in this implementation guide including profiles, extensions, terminology, and other conformance resources.
  - [Actors](actors.html): This page defines the MHR actors.
  - [Capability Statements](capability-statements.html): This page defines the expected FHIR capabilities of MHR actors.
  - [Profiles and Extensions](profiles-and-extensions.html): This page lists the FHIR profiles and extensions that are defined in this guide.
  - [Search Parameters](search-parameters.html): This page lists the FHIR search parameters that are defined in this guide.
  - [Terminology](terminology.html): This page lists the FHIR terminology that are defined in this guide.
- [Examples](examples.html): This page lists the sample instances of FHIR resources conforming to the FHIR profiles defined in this guide.
- Support: This section provides support resources for implementers.
  - [Known Issues](known-issues.html): This page lists known issues with this specification at the time of publishing along with their descriptions.
  - [Downloads](downloads.html): This page provides links to downloadable artefacts including the Agency FHIR NPM package.
- [Change Log](changelog.html): This page documents the version history and changes made to this implementation guide across different releases.
- [License and Legal](legal.html): This page lists the licensing, copyright, and disclaimers under which this guide is issued.

### Relationships with other work

This implementation guide builds on other specifications, helping ensure a consistent approach to data sharing that should ease adoption. The specific guides used, and the portions relevant from each of them are as follows:

{% include dependency-table-short.xhtml %}

### Cross version analysis

{% include cross-version-analysis.xhtml %}

### Global profiles

{% include globals-table.xhtml %}
