# DSAA1001 Fall 2026 Web Update

This directory contains the Fall 2026 lecture materials and the MkDocs source
for the course website. The web workflow has two separate steps:

1. Update the Markdown/PDF references and push the source repository.
2. Build the static website and publish the `gh-pages` branch manually.

## Prerequisites

- Git authentication for `https://github.com/DSACourses/dsaa1001.git`.
- `bash`, `git`, `make`, and `mkdocs` available on `PATH`.
- The updated PDFs present at:
  - `lectures/week0/week0-logistics-slides.pdf`
  - `lectures/week1/1.advanced-learning-sheet-revised.pdf`

## Update Source And Push

Run the script from the web directory:

```bash
cd '/Users/weiwang/Library/CloudStorage/Dropbox/teaching/==HKUST-GZ_teaching/DSAA1001/26Fall/web'
./update-material-links-and-push.sh --dry-run
./update-material-links-and-push.sh
```

The script updates `docs/index.md`, `docs/details.md`, and `Makefile`, then
commits and pushes the selected source files to the current branch. It uses
the `origin` remote by default and adds it as
`https://github.com/DSACourses/dsaa1001.git` if it is missing.

To use a different remote or branch:

```bash
SOURCE_REMOTE=origin SOURCE_BRANCH=main ./update-material-links-and-push.sh
SOURCE_URL=https://github.com/your-account/your-repo.git ./update-material-links-and-push.sh
```

The script refuses to run when unrelated changes are already staged. Review
and commit or unstage those changes first.

## Build And Publish The Web Page

After the source push completes, build and publish the site:

```bash
./deploy-web-manual.sh --dry-run
./deploy-web-manual.sh
```

The script runs `make web-build`, which publishes only these PDFs:

- `week0-logistics-slides.pdf`
- `1.advanced-learning-sheet-revised.pdf`

It then pushes the generated site to the `gh-pages` branch using the
`dsaa-pages` remote. The site URL is:

<https://dsaacourses.github.io/dsaa1001/>

If GitHub access requires a local HTTP proxy, pass it for the deployment:

```bash
PROXY_URL=http://127.0.0.1:7897 ./deploy-web-manual.sh
```

Override the deployment remote or URL when needed:

```bash
DEPLOY_REMOTE=dsaa-pages \
DEPLOY_URL=https://github.com/DSACourses/dsaa1001.git \
./deploy-web-manual.sh
```

The `--dry-run` options build or inspect the changes but do not commit or push
to GitHub.
