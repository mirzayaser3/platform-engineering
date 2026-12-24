# AutonomyGuard moved

The source, documentation and Helm packages now live in [mirzayaser3/AutonomyGuard](https://github.com/mirzayaser3/AutonomyGuard).

Switch an existing Helm repository entry to the new location and download the preview with these commands.

```sh
helm repo add autonomyguard https://raw.githubusercontent.com/mirzayaser3/AutonomyGuard/main/dist --force-update
helm repo update autonomyguard
helm pull autonomyguard/autonomyguard --version 0.6.0
```

This compatibility index points to the standalone project's 0.6.0 preview. New versions will appear in the standalone project. The project links and installation guide inside the package changed during the move, so the new package has a different checksum. The application code is unchanged.

The SHA-256 digest of the standalone package is `0d5c46ad08dda845756e7f5785d4c22dcb1e68dfbf5859d0b5bfee7e1d890203`.
