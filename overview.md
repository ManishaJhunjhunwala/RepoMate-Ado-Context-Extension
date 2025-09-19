# Context Agent Extension

This extension provides a pipeline task that automatically generates and updates
a `repo.context.json` file, helping AI tools and developers understand your repository structure.

## Features
- Generates a context file with repo metadata
- Configurable output path
- Future support: incremental updates, PR creation

## Usage
Add this to your Azure Pipeline:

```yaml
steps:
- task: ContextGenerator@0
  inputs:
    contextOutput: 'repo.context.json'
    commitStrategy: 'pull_request'
