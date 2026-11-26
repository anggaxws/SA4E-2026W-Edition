# Software Architectures for Enterprises · Winter 2026/27

University of Trier · Peter Sturm

This repository is the course anchor for exercise sheets, submission instructions and reviewed student implementations.

## Exercise 1: Lost in Translation

Build autonomous LLM translation services with replaceable communication channels and LLM proxies, external configuration, and a self-developed component composition mechanism. Any programming language satisfying the architectural requirements may be used.

**Submission deadline: 10 January 2027.**

- [Exercise sheet (PDF)](exercises/exercise-1/SA4E-Exercise-1-Lost-in-Translation.pdf)
- [Editable exercise sheet (Typst)](exercises/exercise-1/SA4E-Exercise-1-Lost-in-Translation.typ)
- [How to submit](CONTRIBUTING.md)
- [Example input message](examples/message.json)

The PDF defines the assignment requirements. The example message is sample data, not a reference implementation.

## Submitting your work

1. Fork this repository and create a branch for your solution.
2. Add your implementation, documentation, configurations and experimental data. Choose your own project layout and build system; keep course files and other submissions unchanged.
3. Push your branch to your fork.
4. Open a **pull request against `syssoft-ds/SA4E-2026W-Edition`, branch `main`**, by the deadline. A push to your fork alone is not a submission.

Use the title `Exercise 1 — <GitHub username>` and complete the pull request checklist. Do not include credentials or private personal data: this repository and its pull requests are public.

You do not need to create a directory named after your GitHub username. After review, the instructor collects submissions under the respective username while preserving their internal structure. The pull request may then be closed with a link to the integration commit rather than marked as merged.

## Questions and corrections

Use [Issues](https://github.com/syssoft-ds/SA4E-2026W-Edition/issues) for questions about the assignment and reports of problems with the course material. Use your submission pull request for discussion of your implementation.

## Repository layout

```text
exercises/exercise-1/   Exercise PDF, Typst source and logo asset
examples/              Language-independent sample input
docs/                  Maintainer instructions
<GitHub username>/     Reviewed submissions collected by the instructor
```

To rebuild the PDF, install Typst, Libertinus Serif and DejaVu Sans Mono, then run:

```sh
typst compile exercises/exercise-1/SA4E-Exercise-1-Lost-in-Translation.typ
```
