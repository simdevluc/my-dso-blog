
# Table of Contents

1.  [Docusaurus Learning Journal](#orgf5df686)
    1.  [Prerequisites](#orgce99774)
        1.  [For Emacs Users](#orgb3a9ff5)
    2.  [Forking and configuring the template repository](#org43d8b49)
        1.  [GitHub API](#org88d869d):verb:
    3.  [Configure the Docusaurus project](#orgd728577)
        1.  [Repository Set Up](#orgd4687cf)
        2.  [Configure the docusaurus config file.](#org618cf4b)
    4.  [Generate the markdown file (emacs only)](#orgfa0213a)



<a id="orgf5df686"></a>

# Docusaurus Learning Journal

The [DevSecOps Course](https://developer-akademie.teachable.com/l/products?sortKey=recommended&sortDirection=asc&enrolled=true&courseCategory=DevSecOps) of the [Developer Akademie](https://developerakademie.com/) uses [Docusaurus](https://docusaurus.io/), a tool for managing documentation in form of static webpages.
The Developer Akademie uses docusaurus to track the progress of the course projects.
For the students, it serves as a logbook of their projects and what they have learned so far.
Later on, this can be used as a starting point for a personal blog which can be used in ones resume.

This is a step by step guide on how to set up the &ldquo;Docusaurus Learning Journal&rdquo; based on the Developer Academe&rsquo;s [template repository](https://github.com/Developer-Akademie-DevSecOpsKurs/dev-blog-template).


<a id="orgce99774"></a>

## Prerequisites

-   GitHub Account with an SSH key configured.
    > <https://github.com/>
    > <https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account>


<a id="orgb3a9ff5"></a>

### For Emacs Users

-   Emacs v30.2
    > <https://github.com/d12frosted/homebrew-emacs-plus>
-   Doom v2.24
    > <https://github.com/doomemacs/core>
-   verb (HTTP client used for accessing GitHub&rsquo;s REST API)
    > <https://github.com/federicotdn/verb>


<a id="org43d8b49"></a>

## Forking and configuring the template repository

The template repository can be find here:
<https://github.com/Developer-Akademie-DevSecOpsKurs/dev-blog-template>

Technically, we are not forking the repository. Instead, we are using GitHub&rsquo;s template repository feature.
Follow this guide to manually create your repository from the template.
> [Creating a repository from a template (GitHub Doc)](https://docs.github.com/en/repositories/creating-and-managing-repositories/creating-a-repository-from-a-template)

Or use the GitHub&rsquo;s REST API in the next step.


<a id="org88d869d"></a>

### GitHub API     :verb:

template <https://api.github.com>
Authorization: Bearer {{(auth-source-pick-first-password :host &ldquo;api.github.com&rdquo; :user &ldquo;dso-repo-creation&rdquo;)}}
User-Agent: verb-agent/1.0
Accept: application/vnd.github+json

1.  Generating the repository from the template repository

    > [Create a repository using a template (GitHub REST API)](https://docs.github.com/en/rest/repos/repos?apiVersion=2026-03-10#create-a-repository-using-a-template)
    
        POST /repos/{{(verb-var template-owner)}}/{{(verb-var template-repo)}}/generate
        
        {
          "owner": "{{(verb-var owner)}}",
          "name": "{{(verb-var repo-name)}}",
          "description": "{{(verb-var repo-description)}}",
          "include_all_branches": false,
          "private": false
        }

2.  Configuring the repository for GitHub Pages using GitHub Actions

    For docusaurus to deploy its static webpages via GitHub, we need to set up our repository for GitHub Pages using GitHub Actions.
    > <https://github.com/simdevluc/my-dso-blog/settings/pages>
    
    Guide:
    > [Publishing with a custom GitHub Actions workflow (GitHub Doc)](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site#publishing-with-a-custom-github-actions-workflow)


<a id="orgd728577"></a>

## Configure the Docusaurus project

The steps to configure your docusaurus project are listed in this checklist:
<https://developer-akademie-devsecopskurs.github.io/dso-faq-site/docs/projects/docusaurus-learning-journal/description/>

First we need to set up the repository the feature branch.


<a id="orgd4687cf"></a>

### Repository Set Up

1.  Check out the repository

        echo "Switching inot the project directory."
        cd "${proj_dir}"
        echo $(pwd)
        echo
        
        echo "Cloning the respository ..."
        git clone git@github.com:${owner}/${repository}.git
        echo
        
        echo "Verify if repository was created."
        echo "----------"
        ls -la | grep "$repository"

2.  Create the feature branch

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

3.  Create an environment variable for referencing our git repository

    The repository already contains an [example.env](file:///Users/simon/projects/DevSecOps/my-dso-blog/example.env) file which I will copy to use it as a template.
    
        echo "Switching into the repository directory."
        cd "${proj_dir}/${repository}"
        echo $(pwd)
        echo
        
        echo "Copying the '${template=}' to '.env'"
        cp "$template" .env
        echo
        
        echo "Adding the GIT_REPOSITORY_URL environment variable."
        echo "$env_var" >> .env
        echo
        
        echo "Verifying the result:"
        echo "----------"
        cat .env

4.  Helper Functions

        echo "Switching inot the project directory."
        cd "${proj_dir}"
        echo $(pwd)
        echo
    
        echo "Switching into the repository directory."
        cd "${proj_dir}/${repository}"
        echo $(pwd)
        echo


<a id="org618cf4b"></a>

### Configure the docusaurus config file.

> [docusaurus.config.ts](file:///Users/simon/projects/DevSecOps/my-dso-blog/docusaurus.config.ts)

From now on, all changes will be committed to the `setup-blog` feature branch.
For each checkpoint a separate commit has been created.

Most of the points in the checklist are straight forward. Therefore, I only mention the ones that seems worth mentioning.

-   Following the [DRY principle](https://en.wikipedia.org/wiki/Don't_repeat_yourself) we provide the &rsquo;git repository URL&rsquo; that is stored in the `.env` file through a constant.
    
        const gitRepositoryURL = String(process.env.GIT_REPOSITORY_URL ?? "https://github.com/simdevluc/my-dso-blog")

-   To generate a custom icon, you can use this prompt:
    &ldquo;Please generate a small icon that shows a Phoenix for a DevOps web blog.&rdquo;
    Store your image file under <file:///Users/simon/projects/DevSecOps/my-dso-blog/static/img>.


<a id="orgfa0213a"></a>

## Generate the markdown file (emacs only)

    (org-md-export-to-markdown)

