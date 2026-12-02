%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Docker Skills
description: Use Docker's official skills to give compatible AI coding agents guidance for Docker tasks.
keywords: [docker skills, agent skills, ai coding agents, dockerfile, compose]
@y
title: Docker Skills
description: Use Docker's official skills to give compatible AI coding agents guidance for Docker tasks.
keywords: [docker skills, agent skills, ai coding agents, dockerfile, compose]
@z

@x
  - title: "Install Docker Skills"
    description: "Choose an installation method supported by your coding agent."
    link: /ai/skills/install/
    icon: download
@y
  - title: "Install Docker Skills"
    description: "Choose an installation method supported by your coding agent."
    link: __SUBDIR__/ai/skills/install/
    icon: download
@z

@x
  - title: "Skill catalog"
    description: "Browse available skills and their descriptions in the Docker Skills repository."
    link: https://github.com/docker/skills#readme
    icon: book-open
@y
  - title: "Skill catalog"
    description: "Browse available skills and their descriptions in the Docker Skills repository."
    link: https://github.com/docker/skills#readme
    icon: book-open
@z

@x
Docker Skills are Docker's official, open-source guidance for compatible AI
coding agents. They help agents with Docker tasks, such as improving a Dockerfile,
setting up a Compose application, or answering questions using official Docker
documentation. The collection evolves and doesn't cover every Docker product.
Browse the [repository catalog](https://github.com/docker/skills#readme) for
available skills and their descriptions.
@y
Docker Skills are Docker's official, open-source guidance for compatible AI
coding agents. They help agents with Docker tasks, such as improving a Dockerfile,
setting up a Compose application, or answering questions using official Docker
documentation. The collection evolves and doesn't cover every Docker product.
Browse the [repository catalog](https://github.com/docker/skills#readme) for
available skills and their descriptions.
@z

@x
## Get started
@y
## Get started
@z

@x
1. [Install Docker Skills](install.md) with a method supported by your agent,
   and start a new agent session.
2. Ask for an outcome in plain language, for example, “Make this Dockerfile
   smaller and run as a non-root user.”
3. Review the proposed changes and commands, run your project's tests, and
   confirm destructive operations before approving them. Skills guide the
   agent; they don't replace validation.
@y
1. [Install Docker Skills](install.md) with a method supported by your agent,
   and start a new agent session.
2. Ask for an outcome in plain language, for example, “Make this Dockerfile
   smaller and run as a non-root user.”
3. Review the proposed changes and commands, run your project's tests, and
   confirm destructive operations before approving them. Skills guide the
   agent; they don't replace validation.
@z

@x
## How agents use skills
@y
## How agents use skills
@z

@x
A compatible agent matches your request to descriptions of skills it can
access, then loads the relevant instructions. You don't need to name a skill in
your prompt. A skill is a directory containing a `SKILL.md` file that describes
when and how to use it, with optional references or assets. An agent can use
more than one skill when a task spans Docker products.
@y
A compatible agent matches your request to descriptions of skills it can
access, then loads the relevant instructions. You don't need to name a skill in
your prompt. A skill is a directory containing a `SKILL.md` file that describes
when and how to use it, with optional references or assets. An agent can use
more than one skill when a task spans Docker products.
@z
