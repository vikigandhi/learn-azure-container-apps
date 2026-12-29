# Learn Azure, Part 11: Azure Container Apps

The lab for [Learn Azure Part 11](https://vikigandhi.com/blog/azure/) on vikigandhi.com.

- `app/` is a tiny Node web app, and `Dockerfile` packages it as a container image.
- `main.bicep` describes a Container Apps environment and one app that scales to zero.
- `.github/workflows/deploy.yml` builds the image, pushes it to GitHub Container Registry,
  previews pull requests with what-if, and deploys to Azure on merge, signing in with OIDC (no stored password).
