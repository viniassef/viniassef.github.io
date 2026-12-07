# viniassef.dev

This project is a personal site.

## Structure

- `index.html` — homepage
- `styles.css` — shared styles
- `assets/icons.svg` — shared SVG icon sprite, referenced with `<use>`
- `blog/index.html` — writing index
- `blog/<slug>/index.html` — individual posts
- `.nojekyll` — tells GitHub Pages to serve the files as-is

## Fonts

IBM Plex Sans, Serif, and Mono are self-hosted from `assets/fonts/`, with
`@font-face` declarations in `styles.css`. They are licensed under the SIL Open
Font License 1.1; see `assets/fonts/OFL.txt`.

## Serving locally

The site is plain static HTML, so you can preview it with Python's built-in server:

```sh
python3 -m http.server 8000
```

Then open http://localhost:8000 in your browser.

## Adding a post

1. Copy an existing post directory in `blog/` and rename it.
2. Update the title, description, date, and article content.
3. Add a link to it in `index.html` and `blog/index.html`. The homepage keeps only the 5 most recent posts, and both lists are numbered in decreasing order; update the `start` attribute on each list. See the comments inside those files for the exact steps.
4. Commit and push. GitHub Pages publishes the changes.
