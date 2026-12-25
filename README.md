# sanderman01.github.io

Personal site of Alexander Verbeek, built with [Hugo](https://gohugo.io/). It uses its own templates: no theme and no npm.

## Preview

```sh
hugo server
```

Then open <http://localhost:1313>.

## Write a post

Add `content/blog/YYYY-MM-DD-some-title.md`. The filename sets the date and the URL (`/YYYY/MM/DD/some-title.html`).

```markdown
---
title: Some title
tags: [airship game]
---
Text in Markdown.

![Description of the image](/assets/images/some-folder/picture.jpg "Optional caption")

{{< video youtube="VIDEO_ID" title="What the video shows" >}}
```

* Put full-size images in `assets/images/`. Smaller versions are made during the build.
* A video needs a thumbnail at `assets/images/video/VIDEO_ID.jpg`.
* The newest post tagged `airship game` is linked from the homepage. The image next to it is set in `content/_index.md`.

## Resume PDF with private details

The public resume leaves out phone, address and birth year. To make a PDF that includes them, create `private/contact.yaml`. Git ignores that folder.

```yaml
phone: "+00 00 000 00 00"
# address: "..."
# birth_year: ...
```

Then run `./make-resume-pdf.sh`. It needs Chrome or Chromium and writes `private/Alexander-Verbeek-Resume.pdf`.

## Deploy

Pushing to `master` builds and publishes the site with GitHub Actions. The Hugo version is pinned in `.github/workflows/deploy.yml`.

## Credits

[Bricolage Grotesque](https://github.com/ateliertriay/bricolage) is licensed under the SIL Open Font License, see `static/fonts/OFL.txt`. Game artwork belongs to the respective publishers.
