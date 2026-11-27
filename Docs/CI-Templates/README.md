# GitHub automation templates

The macOS build and browser preview templates in this directory are inactive. The [macOS release workflow](../../.github/workflows/release.yml) uses Developer ID signing and Apple's notarization service. See the [release setup](../../README.md#публичный-релиз-macos) for its credentials.

To enable automation later, copy the desired YAML files into `.github/workflows/` and push using a credential authorized to update GitHub Actions workflows. The existing public browser scene is deployed from this repository’s main branch/root through GitHub Pages. Its root files are preserved; the optional workflow template is manual.
