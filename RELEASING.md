# Releasing a version

Versions are published to <https://fhir.awmf.org/ig> with the IG Publisher's
`-go-publish` process, by the workflow *Publish IG Version*
([ig-publish-version.yml](.github/workflows/ig-publish-version.yml)), which runs
[publish-version.sh](scripts/publish-version.sh). The CI build of `main` is published
separately at `ci-build/` by [ig-publish.yml](.github/workflows/ig-publish.yml).

0.2.0 was published with the canonical `http://fhir.awmf.org/awmf.ig`. The website
moves to the new canonical with the publication of 0.3.0. See
[The move to the new canonical](#the-move-to-the-new-canonical).

## 1. Prepare the release in a pull request

In `sushi-config.yaml`, set `version` and `releaseLabel` (the label in the page
header, for example `Draft`; the CI build replaces it with `ci-build`).

Add or update `publication-request.json` in the repository root:

```json
{
  "package-id": "awmf.ig",
  "version": "0.3.0",
  "path": "https://fhir.awmf.org/ig/0.3.0",
  "mode": "working",
  "status": "draft",
  "sequence": "STU1",
  "desc": "One sentence about this version",
  "first": false,
  "allow-current-dependencies": true
}
```

- `mode`: `working` publishes the version at its path only. `milestone` also makes
  it the current version at the canonical and marks the earlier versions as
  outdated. `technical-correction` replaces the current milestone.
- `status` and `sequence` appear in the version history and in the publish box of
  every page. 0.2.0 is `draft` in the sequence `STU1`.
- `allow-current-dependencies`: needed as long as the IG depends on the EBM
  packages as `current`, because no R6 version of them is published. The GitHub
  release of each version carries the EBM packages it was built with.
- `first` is `true` only when no version of the IG was published before and the
  website has no `package-list.json`. `-go-publish` then creates the file and needs
  more fields: `title`, `category` and `introduction` for the version history,
  `ci-build` (the canonical followed by `/ci-build`), and `registry-description`,
  `registry-country` and `registry-authority`.

The QA report of the pull request's CI build (artifact `ig-qa-reports`, `qa.html`,
section *Publication Request*) checks the request against the published versions.
`publish-version.sh` checks it again before it builds.

The pull request can stay open until the version is released: the dry run does
not need it merged. Update it with `main` before the last dry run, so that the dry
run builds what will be tagged.

## 2. Dry run

Run *Publish IG Version* with `release_ref` set to the branch of the pull request
and `publish` unchecked. A dry run takes any branch, tag or commit that has a
`publication-request.json`. The run downloads the website from the server, builds
the IG and runs `-go-publish` on the copy. That means two builds for a working
release and three for a milestone. Nothing is uploaded.

The workflow runs only when it is started by hand. Its file comes from the branch
chosen under *Use workflow from* (`main` by default); choose the pull request's
branch there too if the pull request changes the workflow.

The run uses the latest release of the IG Publisher, as the CI build does;
`qa.html` names the version. If a new Publisher release appears before the
publication, run the dry run again.

Review:

- the job summary, which lists the files that would be uploaded per folder;
- the artifact `publication-review-<ref>` (a slash in the ref becomes `-`):
  `qa.html`, the `-go-publish` log and announcement, the new `package-list.json`
  and `upload-changes.txt` (every file that would be uploaded).

## 3. Merge and tag

When the version is to be released, merge the pull request and tag the merge
commit:

```sh
git fetch origin
git tag v0.3.0 origin/main
git push origin v0.3.0
```

The tag must be `v` followed by the version, and it must be on `main`.

## 4. Publish

Run the workflow with `release_ref` set to the tag and `publish` checked. A
publication takes only the tag. The run waits for approval in the `publication`
environment and repeats the dry run on the tag. Then it:

- stops if `package-list.json` on the server changed during the build;
- uploads the staged website, sending `package-list.json`, the history page and
  the feeds last, and never deletes anything on the server;
- checks the published files over HTTPS;
- creates the GitHub release for the tag with the AWMF package and the EBM
  packages.

## The website

`./ig` on register.awmf.org is the web folder of `-go-publish`. The web server
serves it at <https://fhir.awmf.org/ig>:

- `package-list.json`, `history.html`, `package-feed.xml`, `publication-feed.xml`
  and `package-registry.json` are maintained by `-go-publish`.
  `publish-setup.json` configures it; `publish-version.sh` creates it, the feeds
  and the registry when they are missing.
- Every version has its own folder. A milestone is also copied to the root.
- `ci-build/` belongs to the CI workflow. The release workflow neither downloads
  nor uploads it.

Canonical URLs such as
`https://fhir.awmf.org/ig/StructureDefinition/awmf-guideline` redirect with
static HTML pages (`"server": "cloud"` in `publish-setup.json`).

## The move to the new canonical

0.2.0 was published with the canonical `http://fhir.awmf.org/awmf.ig`, in the
folder `./awmf.ig`. With the first publication at the new canonical the website
moves to `./ig`, as a copy:

- While `./ig` has no `package-list.json`, the release workflow downloads the
  website from `./awmf.ig`. No workflow writes to that folder.
- `publish-version.sh` moves `package-list.json` in the downloaded copy to the
  new canonical: `canonical` becomes `https://fhir.awmf.org/ig`, and the paths
  become `https://fhir.awmf.org/ig/0.2.0` and `https://fhir.awmf.org/ig/ci-build`.
- `-go-publish` adds the new version to the copy and updates the history and the
  publish boxes of 0.2.0. The publication uploads the complete website to `./ig`.

0.2.0 keeps the canonical it was published with in its package and resources;
only its address changes. It was published with PHP redirects, which the server
does not execute, so its canonical URLs did not resolve at the old address.

After the first publication to `./ig`, the web server should redirect
`http://fhir.awmf.org/awmf.ig/…` to `https://fhir.awmf.org/ig/…`. `./awmf.ig` can
then be removed, and so can `previous_canonical` in `publish-version.sh` and
`OLD_WEB_PATH` in the workflow.

## Running it locally

`-go-publish` copies the whole source folder for its builds, including
`input-cache/`, so run it from a clean checkout of the tag. It needs Java, Node.js,
Ruby and curl, as in the `hl7fhir/ig-publisher-base` image.

```sh
rsync -a -e 'ssh -p 221' --exclude /ci-build/ \
  awmf_ig_publisher@register.awmf.org:./ig/ ../site/
./scripts/publish-version.sh --web ../site --work ../work
```

The script changes only `../site` and `../work`. Until the website has moved,
download it from `./awmf.ig/` instead of `./ig/`.

## One-time setup

- Settings > Environments: create `publication` and add the required reviewers.
  Otherwise GitHub creates the environment on the first run without protection.
- The secret `AWMF_IG_SSH_KEY`, which the CI workflow also uses.
- The web server must serve the folder `./ig` of the deploy account at
  <https://fhir.awmf.org/ig> and redirect the old address to it (see
  [The move to the new canonical](#the-move-to-the-new-canonical)). The server's
  administrator sets this up. The deploy account runs an SSH command as its
  words, without a shell, so the workflows send one plain command per call.
