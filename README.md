---
author: Simon Lucas
---

- [My Dev(Sec)Ops Blog](#my-devsecops-blog)
  - [Repository Description](#repository-description)
  - [Quickstart](#quickstart)
    - [Prerequisites](#prerequisites)
  - [Repository Structure](#repository-structure)
  - [Deployment](#deployment)
    - [Deploy to Github Pages](#deploy-to-github-pages)
    - [Deploying using NGINX](#deploying-using-nginx)
  - [For Emacs Users](#for-emacs-users)
    - [Conversion](#conversion)

# My Dev(Sec)Ops Blog

This website is built using [Docusaurus](https://docusaurus.io/), a
modern static website generator.

## Repository Description

This repository hosts a developer blog built with Docusaurus. It
includes tools and scripts for creating, managing, and deploying static
web content. The software supports rapid local development, customizable
theming, and seamless deployment to platforms like GitHub Pages or
NGINX.

## Quickstart

### Prerequisites

- [Node.js](https://nodejs.org/) (v24 or later recommended)
- [Docker](https://www.docker.com/products/docker-desktop) (only
  required if [deploying using NGINX](#deploying-using-nginx))

1.  Installation

        $ npm install

2.  Local Development

        $ npm start

    This command starts a local development server and opens up a
    browser window. Most changes are reflected live without having to
    restart the server.

3.  Build

        $ npm run build

    This command generates static content into the `build` directory and
    can be served using any static contents hosting service.

4.  Deployment

    In order to deploy onto Github Pages, ensure that your
    `docusaurus.config.ts` conforms with the [documentation
    guidelines](https://docusaurus.io/docs/deployment#deploying-to-github-pages).
    After that is ensured run the following command to deploy:

        $ USE_SSH=true npm run deploy

For detailed information about deploying this Docusaurus project, refer
to the [Deployment](#deployment) section below.

## Repository Structure

The repository is organized as follows:

- `blog/`: Contains markdown files for blog posts. Blog-related metadata
  is automatically picked up by the Docusaurus configuration.
- `docs/`: Contains markdown files for documentation. These files are
  referenced in `sidebars.ts` to define the sidebar structure.
- `src/`: Contains custom React components, CSS, and JavaScript for
  additional functionality or theming.
- `static/`: Stores static assets (e.g., images, icons) served directly
  without processing.
- `sidebars.ts`: Configures the structure of sidebars in the
  documentation section.
- `docusaurus.config.ts`: Main configuration file for customizing and
  managing Docusaurus behavior.
- `build/`: Generated after running the `npm run build` command.
  Contains the static website files ready for deployment.

New content can be added as follows:

- Add new documentation files to the `docs/` folder.
- Add new blog posts to the `blog/` folder. No additional configuration
  is required.

## Deployment

This project is configured with [GitHub
Action](https://docs.github.com/en/actions) using a
[Workflow](https://docs.github.com/en/actions/concepts/workflows-and-actions/workflows)
for deployment defined in the `.github/workflows/deploy.yaml` file.
Meaning, whenever we push to our default branch (main) our docusaurus
project gets deployed automatically using the configurations from the
`example.env` file.

You can check the deployment pipeline under the *Actions* tab in you
github repository.

[github.com/simdevluc/my-dso-blog/actions](https://github.com/simdevluc/my-dso-blog/actions)

After a successful deployment, your docusaurus blog should be available
under:

[simdevluc.github.io*my-dso-blog*](https://simdevluc.github.io/my-dso-blog/)

### Deploy to Github Pages

To deploy using SSH:

    $ USE_SSH=true npm run deploy

**Note:** If you have checked out the repository via SSH, `USE_SSH` is
automatically inferred to `true`. \>
<https://docusaurus.io/docs/2.x/deployment#environment-settings>

To deploy without using SSH, run:

    $ GIT_USER=<Your GitHub username> npm run deploy

If you are using GitHub pages for hosting, this command is a convenient
way to build the website and push to the `gh-pages` branch.

### Deploying using NGINX

To deploy the site using NGINX and Docker, follow this
[guide](./docs/guides/deploy-docusaurus-with-docker-and-nginx.md)

## For Emacs Users

If you are an emacs user, you can of course write your content in
org-mode.

For now, create your org file right next to the markdown file.
Docusaurus ignores all non-markdown files. Later, when the repository
grows we should move them to a dedicated `org` directory.

Once you have created an org file, you should always edit the org file
instead of the markdown file.

At the moment, we have the following org files:

- README.org -\> README.md
- docusaurus-blog.org -\> docusaurus-blog.md

### Conversion

- To convert your org file to markdown run:

  `M-x org-export-dispatch m o`

- In case you have a markdown template, you can convert the markdown org
  using \[pandoc\](<https://pandoc.org/index.html>):

  `M-x org-export-dispatch O o`

  or use the command line:

  `pandoc -f markdown -t org -o <file.org>`
