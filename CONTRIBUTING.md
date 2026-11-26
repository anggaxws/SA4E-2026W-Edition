# Submitting Exercise 1

**Deadline: 10 January 2027.** Submit through a pull request to `syssoft-ds/SA4E-2026W-Edition:main`.

## 1. Fork and create a working branch

Click **Fork** on the course repository, then clone your fork. Replace `YOUR-USERNAME` below with your GitHub username:

```sh
git clone https://github.com/YOUR-USERNAME/SA4E-2026W-Edition.git
cd SA4E-2026W-Edition
git switch -c exercise-1
```

## 2. Add your solution

You may choose your project directory names, programming language and build system. A dedicated project directory such as `lost-in-translation/` is convenient, but not mandatory. You do not need to create a directory named after your username.

Keep the exercise sheets, repository instructions, examples, GitHub configuration and other students' submissions unchanged. Do not include generated build directories, downloaded models, dependency caches or credentials.

Include everything listed in Section 9 of the exercise sheet:

- Complete service source, the self-developed composition mechanism and all channel components.
- A functional LLM proxy and the deterministic mock proxy.
- Build and execution instructions, dependencies and example configuration files.
- Reproducible configuration for the distributed validation pipeline.
- Architecture documentation including a diagram, component integration instructions and transport conventions.
- Input and output data for at least five texts and a discussion of the experiment.

Explain how to supply any required credentials externally. Use placeholders in configuration examples.

## 3. Push and open the pull request

Stage your solution files explicitly, review the changes, commit, and push your branch:

```sh
git add <your-solution-path>
git diff --cached
git commit -m "Submit Exercise 1: Lost in Translation"
git push -u origin exercise-1
```

On GitHub, choose **Compare & pull request**. Confirm:

- Base repository: `syssoft-ds/SA4E-2026W-Edition`
- Base branch: `main`
- Head repository: your fork
- Compare branch: `exercise-1`

Use the title `Exercise 1 — YOUR-USERNAME`. Fill in the template and mark the pull request ready for review before the deadline. Check that **Files changed** contains only your intended submission.

Pushing to your fork alone does not submit your work. Keep the pull request open for review. Additional commits pushed to the same branch update it; changes after the deadline remain visible in the commit history.

## 4. After review

The instructor may request corrections through the pull request. After review, the instructor collects the submission under your GitHub username while preserving its internal structure, then closes the pull request with a link to the integration commit. A closed pull request does not need to display “merged” to count as a reviewed submission.
