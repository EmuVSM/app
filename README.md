# Emu VSM

Virtual system modelling: real firmware on emulated microcontrollers, co-simulated live with the
circuit around it.

Emu VSM is proprietary software. This repository holds no source code. It is where you:

- **Download** installers, under [Releases](../../releases).
- **Report problems and ask for features**, under [Issues](../../issues).

---

## Maintainers

The workflows here check out the private source, then test, package and sign it. They are started by
hand (Actions tab, "Run workflow"): `CI` for the gates on any branch, `Release` for a version. A
release is created as a draft; try the installers, then publish it. The Windows app and
installer are signed; the uninstaller, which NSIS generates inside the installer, is not.

### Settings

| Where | Name | What |
|---|---|---|
| Secret | `SOURCE_DEPLOY_KEY` | private half of a read-only deploy key of the source repository |
| Secret | `LOG_PASSPHRASE` | encrypts the logs of failed steps |
| Variable | `AZURE_CLIENT_ID`, `AZURE_TENANT_ID`, `AZURE_SUBSCRIPTION_ID` | OIDC sign-in to Azure |
| Variable | `AZURE_SIGNING_ENDPOINT`, `AZURE_SIGNING_ACCOUNT`, `AZURE_CERTIFICATE_PROFILE` | Artifact Signing |
| Variable | `APPLE_SIGNING_IDENTITY`, `APPLE_API_KEY`, `APPLE_API_ISSUER` | macOS signing and notarization |
| Secret | `APPLE_CERTIFICATE` (base64 `.p12`), `APPLE_CERTIFICATE_PASSWORD`, `APPLE_API_KEY_P8` | macOS |

Create an environment named `release`, limited to the `main` branch and with a required reviewer.
The Azure federated credential trusts exactly this subject:

```
repo:EmuVSM@374036742/app@1518179967:environment:release
```

### Public repository rules

- No workflow runs on pull requests.
- Build and test output never goes to the public log: it quotes private source.
- `target/` is never cached or uploaded.

A failed step uploads `logs.tar.gz.enc` (kept 7 days):

```sh
openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -in logs.tar.gz.enc | tar -xzf -
```
