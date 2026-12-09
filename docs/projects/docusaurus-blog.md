---
author: Simon Lucas
date: \<2026-12-04 Fri\>
title: Docusaurus Blog
---

# Docusaurus Blog

The [DevSecOps Course](https://developer-akademie.teachable.com/l/products?sortKey=recommended&sortDirection=asc&enrolled=true&courseCategory=DevSecOps) of the [Developer Akademie](https://developerakademie.com/) uses [Docusaurus](https://docusaurus.io/) a tool for managing documentation in form of static webpages. It is used by the Developer Akademie to track the progress of the student's course projects. For the students, it serves as a logbook of their projects and to document their learning progress. Later on, this can be used as a starting point for a personal blog, which can be used in one's resume.

This is a step-by-step guide on how to set up the "Docusaurus Blog" based on the Developer Akademie's [template repository](https://github.com/Developer-Akademie-DevSecOpsKurs/dev-blog-template).

## Prerequisites

- GitHub Account with an SSH key configured.
  - [github.com](https://github.com)
  - [Adding a new SSH key to your GitHub account (GitHub Doc)](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account)
  - [Personal access token](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens) To use [GitHub's REST API](https://docs.github.com/en/rest)

### For Emacs Users

If you are an emacs user you can download the [org file](docusaurus-blog.org) of this manual.

In the fashion of [literate programming](https://en.wikipedia.org/wiki/Literate_programming), the org file provides [Babel](https://orgmode.org/worg/org-contrib/babel/index.html) code blocks which can be executed within the documentation to follow the steps in the manual, similar to [jupyter notebooks](https://en.wikipedia.org/wiki/Project_Jupyter#Jupyter_Notebook).

- Emacs v30.2

  [github.com/d12frosted/homebrew-emacs-plus](https://github.com/d12frosted/homebrew-emacs-plus)

- Doom v2.24

  [github.com/doomemacs/core](https://github.com/doomemacs/core)

- verb (HTTP client used for accessing GitHub's REST API)

  [github.com/federicotdn/verb](https://github.com/federicotdn/verb)

- pandoc (to convert org to markdown files)

  [github.com/jgm/pandoc](https://github.com/jgm/pandoc)

## Fork and configure the template repository

The template repository can be found here: [github.com/Developer-Akademie-DevSecOpsKurs/dev-blog-template](https://github.com/Developer-Akademie-DevSecOpsKurs/dev-blog-template)

Technically, we are not forking the repository. Instead, we are using GitHub's template repository feature. Follow this guide to manually create your repository from the template.

[Creating a repository from a template (GitHub Doc)](https://docs.github.com/en/repositories/creating-and-managing-repositories/creating-a-repository-from-a-template)

Or use the GitHub's REST API in the next step.

### GitHub API

```verb
template https://api.github.com
Authorization: Bearer {{(auth-source-pick-first-password :host "api.github.com" :user "dso-repo-creation")}}
User-Agent: verb-agent/1.0
Accept: application/vnd.github+json
```

1.  Generate the repository from the template repository

    [Create a repository using a template (GitHub REST API)](https://docs.github.com/en/rest/repos/repos?apiVersion=2026-03-10#create-a-repository-using-a-template)

    ```verb
    POST /repos/{{(verb-var template-owner)}}/{{(verb-var template-repo)}}/generate

    {
      "owner": "{{(verb-var owner)}}",
      "name": "{{(verb-var repo-name)}}",
      "description": "{{(verb-var repo-description)}}",
      "include_all_branches": false,
      "private": false
    }
    ```

2.  Configure the repository for GitHub Pages using GitHub Actions

    For docusaurus to deploy its static webpages via GitHub, we need to set up our repository for GitHub Pages using GitHub Actions:

    [github.com/simdevluc/my-dso-blog/settings/pages](https://github.com/simdevluc/my-dso-blog/settings/pages)

    Since I couldn't find an endpoint for this, please make the changes manually by following this guide:

    [Publishing with a custom GitHub Actions workflow (GitHub Doc)](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site#publishing-with-a-custom-github-actions-workflow)

## Configure the Docusaurus project

The steps to configure your docusaurus project are listed in this checklist:

[developer-akademie-devsecopskurs.github.io/dso-faq-site/docs/projects/docusaurus-learning-journal/description/](https://developer-akademie-devsecopskurs.github.io/dso-faq-site/docs/projects/docusaurus-learning-journal/description/)

First, we need to set up the repository and the feature branch.

### Repository Set Up

1.  Check out the repository

    `git clone git@github.com:${owner}/${repository}.git`

    ``` bash
    echo "Switching into the project directory."
    cd "${proj_dir}"
    echo $(pwd)
    echo

    echo "Cloning the respository ..."
    git clone git@github.com:${owner}/${repository}.git
    echo

    echo "Verify if repository was created."
    echo "----------"
    ls -la | grep "$repository"
    ```

2.  Create the feature branch

    `git checkout -b setup-blog main`

    ``` bash
    echo "Switching into the repository directory."
    cd "${proj_dir}/${repository}"
    echo $(pwd)
    echo

    echo "Create and checkout the feature branch '${feature_branch}'"
    git checkout -b setup-blog main
    echo

    echo "Run git status:"
    echo "----------"
    git status
    ```

3.  Adjust environment variables according to your github repository

    ℹ️ Besides the `example.env` file, you do NOT need a `.env` file. The `.env` file gets auto-generated during the deployment process by copying the example.env file. See `.github/workflows/deploy.yaml`.

    Therefore, we only need to adjust the example.env file.

    ``` bash
    echo "Switching into the repository directory."
    cd "${proj_dir}/${repository}"
    echo $(pwd)
    echo

    cat << EOF > example.env
    DEPLOYMENT_URL=https://simdevluc.github.io
    DEPLOYMENT_BRANCH=main
    BASE_URL=/my-dso-blog/
    GITHUB_ORG=simdevluc
    GITHUB_PROJECT=my-dso-blog
    GIT_REPOSITORY_URL=https://github.com/simdevluc/my-dso-blog
    EOF

    echo "Verifying the result:"
    echo "----------"
    cat example.env
    ```

4.  Helper Functions

    ``` bash
    echo "Switching into the project directory."
    cd "${proj_dir}"
    echo $(pwd)
    echo
    ```

    ``` bash
    echo "Switching into the repository directory."
    cd "${proj_dir}/${repository}"
    echo $(pwd)
    echo
    ```

### Configure the docusaurus config file.

`docusaurus.config.ts`

From now on, all changes will be committed to the `setup-blog` feature branch. For each checkpoint a separate commit has been created.

Most of the points in the checklist are straight forward. Therefore, I only mention the ones that seems worth mentioning.

- Following the [DRY principle](https://en.wikipedia.org/wiki/Don't_repeat_yourself) we provide the 'git repository URL' that is stored in the `.env` file through a constant.

  ``` conf
  const gitRepositoryURL = String(process.env.GIT_REPOSITORY_URL ?? "https://github.com/simdevluc/my-dso-blog")
  ```

- To generate a custom icon, you can use this prompt:

  *Please generate a small icon that shows a Phoenix for a DevOps web blog.*

  Store your image file under `/static/img`.

## Deploy the project on GitHub

❗Do not use the npm command `npm run deploy` as described in the original README.md file.

This project is configured with [GitHub Action](https://docs.github.com/en/actions) using a [Workflow](https://docs.github.com/en/actions/concepts/workflows-and-actions/workflows) for deployment defined in the `.github/workflows/deploy.yaml` file. Meaning, whenever we push to our default branch (main) our docusaurus project gets deployed automatically using the configurations from the `example.env` file.

You can check the deployment pipeline under the *Actions* tab in you github repository.

[github.com/simdevluc/my-dso-blog/actions](https://github.com/simdevluc/my-dso-blog/actions)

After a successful deployment, your docusaurus blog should be available under:

[simdevluc.github.io*my-dso-blog*](https://simdevluc.github.io/my-dso-blog/)

## Generate the markdown file (emacs only)

❗We cannot use org's own `org-md-export-to-markdown` command because it does not fully support [GitHub's Flavored Markdown](https://github.github.com/gfm/). For instance, there is no auto-fencing via triple back tiks ```` ``` ```` for code blocks.

Therefore, we export the org file using [ox-pandoc](https://github.com/kawabata/ox-pandoc), which explicitly supports gfm.

```elisp
(org-pandoc-export-to-gfm)
```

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

[localhost:3000/my-dso-blog/docs/projects/docusaurus-learning-journal](http://localhost:3000/my-dso-blog/docs/projects/docusaurus-learning-journal)
