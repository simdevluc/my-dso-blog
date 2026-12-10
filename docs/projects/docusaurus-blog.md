---
author: Simon Lucas
date: \<2026-12-04 Fri\>
title: Docusaurus Blog
---

# Docusaurus Blog

The [DevSecOps
Course](https://developer-akademie.teachable.com/l/products?sortKey=recommended&sortDirection=asc&enrolled=true&courseCategory=DevSecOps)
of the [Developer Akademie](https://developerakademie.com/) uses
[Docusaurus](https://docusaurus.io/) a tool for managing documentation
in form of static webpages. It is used by the Developer Akademie to
track the progress of the student's course projects. For the students,
it serves as a logbook of their projects and to document their learning
progress. Later on, this can be used as a starting point for a personal
blog, which can be used in one's resume.

This is a step-by-step guide on how to set up the "Docusaurus Blog"
based on the Developer Akademie's [template
repository](https://github.com/Developer-Akademie-DevSecOpsKurs/dev-blog-template).

## Prerequisites

- GitHub Account with an SSH key configured.
  - [github.com](https://github.com)
  - [Adding a new SSH key to your GitHub account (GitHub
    Doc)](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account)
  - [Personal access
    token](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens)
    To use [GitHub's REST API](https://docs.github.com/en/rest)

## Fork and configure the template repository

The template repository can be found here:

- [github.com/Developer-Akademie-DevSecOpsKurs/dev-blog-template](https://github.com/Developer-Akademie-DevSecOpsKurs/dev-blog-template)

Technically, we are not forking the repository. Instead, we are using
GitHub's template repository feature. Follow this guide to manually
create your repository from the template.

- [Creating a repository from a template (GitHub
  Doc)](https://docs.github.com/en/repositories/creating-and-managing-repositories/creating-a-repository-from-a-template)

### Configure the repository for GitHub Pages using GitHub Actions

For docusaurus to deploy its static webpages via GitHub, we need to set
up our repository for GitHub Pages using GitHub Actions:

- [github.com/simdevluc/my-dso-blog/settings/pages](https://github.com/simdevluc/my-dso-blog/settings/pages)

To set up your repository for publishing GitHub Pages via GitHub Actions
follow this guide:

- [Publishing with a custom GitHub Actions workflow (GitHub
  Doc)](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site#publishing-with-a-custom-github-actions-workflow)

## Configure the Docusaurus project

The steps to configure your docusaurus project are listed in this
checklist:

- [docusaurus-learning-journal - project
  checklist](https://docs.google.com/document/d/1Fgqq6oEglfs3wFQRhhX2bNFETaG85biYaJo27bIVwo8/edit?tab=t.0#heading=h.pofwqlyd2yfu)

First, we need to set up the repository and the feature branch.

### Repository Set Up

1.  Check out the repository

    ``` bash
    git clone git@github.com:${owner}/${repository}.git
    ```

2.  Create the feature branch

    ``` bash
    git checkout -b setup-blog main
    ```

3.  Adjust environment variables according to your github repository

    ℹ️ Besides the `example.env` file, you do NOT need a `.env` file.
    The `.env` file gets auto-generated during the deployment process by
    copying the example.env file. See `.github/workflows/deploy.yaml`.

    Therefore, we only need to adjust the example.env file. From within
    the project root directory run this script or adjust the file
    manually in you editor.

    Before copy & pasting the script make sure to replace the `<...>`
    fields according to your repository settings.

    ``` bash
    cat << EOF > example.env
    DEPLOYMENT_URL=https://<owner>.github.io
    DEPLOYMENT_BRANCH=main
    BASE_URL=/<repository-name>/
    GITHUB_ORG=<organization/user>
    GITHUB_PROJECT=<project-name>
    GIT_REPOSITORY_URL=<githug-repository-url>
    EOF

    echo "Verifying the result:"
    echo "----------"
    cat example.env
    ```

    Here is my example configuration which you can use as a reference.

    ```dotenv
    DEPLOYMENT_URL=https://simdevluc.github.io
    DEPLOYMENT_BRANCH=main
    BASE_URL=/my-dso-blog/
    GITHUB_ORG=simdevluc
    GITHUB_PROJECT=my-dso-blog
    GIT_REPOSITORY_URL=https://github.com/simdevluc/my-dso-blog
    ```

### Configure the docusaurus config file.

You find the `docusaurus.config.ts` in the project's root directory.

From now on, all changes will be committed to the `setup-blog` feature
branch. For each checkpoint a separate commit has been created.

Most of the points in the checklist are straight forward. Therefore, I
only mention the ones that seems worth mentioning.

- Following the [DRY
  principle](https://en.wikipedia.org/wiki/Don't_repeat_yourself) we
  provide the 'git repository URL' that is stored in the `.env` file
  through a constant.

  ``` conf
  const gitRepositoryURL = String(process.env.GIT_REPOSITORY_URL ?? "https://github.com/simdevluc/my-dso-blog")
  ```

- To generate a custom icon, you can use this prompt:

  *Please generate a small icon that shows a Phoenix for a DevOps web
  blog.*

  Store your image file under `/static/img`.

## Deploy the project on GitHub

❗Do not use the npm command `npm run deploy` as described in the
original README.md file.

This project is configured with [GitHub
Action](https://docs.github.com/en/actions) using a
[Workflow](https://docs.github.com/en/actions/concepts/workflows-and-actions/workflows)
for deployment defined in the `.github/workflows/deploy.yaml` file.
Meaning, whenever we push to our default branch (main) our docusaurus
project gets deployed automatically using the configurations from the
`example.env` file.

You can check the deployment pipeline under the *Actions* tab in you
github repository.

- [github.com/simdevluc/my-dso-blog/actions](https://github.com/simdevluc/my-dso-blog/actions)

After a successful deployment, your docusaurus blog should be available
under:

- [simdevluc.github.io*my-dso-blog*](https://simdevluc.github.io/my-dso-blog/)

## Test the project

### Install the Dependencies

``` bash
npm install
```

### Start the Local Server

``` bash
npm start
```

Navigate to file document on localhost to verify the content.

- [localhost:3000/my-dso-blog/docs/projects/docusaurus-learning-journal](http://localhost:3000/my-dso-blog/docs/projects/docusaurus-learning-journal)
