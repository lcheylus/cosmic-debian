# How to publish a new Release

To publish a new release corresponding to a [COSMIC Epoch
release](https://github.com/pop-os/cosmic-epoch/releases):

1. Run **Build COSMIC apps** (`.github/workflows/build-apps.yml`) and **Build
   COSMIC components** (`.github/workflows/build-components.yml`) workflows with
input version `a.b.c` corresponding to a new COSMIC Epoch release (tag =
`epoch-<a.b.c>`).
2. If everything is OK, create a new tag `a.b.c` corresponding to the COSMIC
   Epoch release `epoch-a.b.c`
3. Push tag to GitHub repository with `git push --tags` command
4. The **Publish COSMIC release** workflow
   (`.github/workflows/release-cosmic.yml`) will start automatically to build
Debian packages and publish a new release
5. After the publication of a new release, update Debian APT Repository by
   running manually the workflow **Update COSMIC APT repository**
(`.github/workflows/update-apt-repo.yml`).
