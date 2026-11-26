# Reviewing and collecting submissions

The exercise deadline is 10 January 2027. Review the pull request history when determining what was submitted by the deadline.

1. Check the source, documentation, experiment data and acceptance criteria in the PDF.
2. Confirm the submission changes only the student's own solution files.
3. Review the submitted code before running it. Use an isolated environment for any execution and supply credentials separately.
4. Record feedback in the pull request and allow corrections as appropriate.
5. When collecting an accepted submission, use its reviewed commit as the source. Place its solution files under `<GitHub username>/`, preserving their internal structure and excluding unchanged course files. Do not overwrite existing submissions.
6. Commit the collected submission, credit the student's contribution, and record the source pull request URL and reviewed commit SHA in the integration commit message.
7. Close the original pull request with a link to the integration commit. Directly merging it is not required.

No workflow automatically runs code from student pull requests. Build systems and languages are deliberately unrestricted. Review is based on the assignment, not merely on the template's checkboxes.

When changing the assignment, update the Typst source and rebuild the PDF in the same commit. Keep the deadline consistent in the PDF, README and contributing guide.
