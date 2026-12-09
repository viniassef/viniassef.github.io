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

The site is plain static HTML, served by Python's built-in HTTP server:

```sh
make serve
```

Then open http://localhost:8000 in your browser.

`make serve` binds to `127.0.0.1:8000` by default. Override the port (or host) on
the command line:

```sh
make serve PORT=4242
make serve HOST=0.0.0.0 PORT=4242
```

Run `make` on its own to list the available targets. Without `make`, run the same
server directly:

```sh
python3 -m http.server 8000
```

## Adding a post

1. Copy an existing post directory in `blog/` and rename it; the directory name is the post's URL slug.
2. Update the title, description, date, and article content.
3. Add the post to the lists in `index.html` and `blog/index.html`, following the rules below.
4. Commit and push. GitHub Pages publishes the changes.

### Post lists

Both lists are ordered newest first and show a date, so there is no numbering to maintain.

- `blog/index.html` lists every post.
- `index.html` keeps only the 5 most recent: insert the new entry at the top and delete the oldest if the list now has more than 5 items.

Paste this template as the first `<li>` in both lists:

```html
<li>
  <a class="post-title" href="my-new-post/">My New Post Title</a>
  <p class="post-meta"><time datetime="YYYY-MM-DD">Month D, YYYY</time> · Flow</p>
</li>
```

The `href` must point to a post directory that contains an `index.html`: use `blog/my-new-post/` in `index.html` and `my-new-post/` in `blog/index.html`. Use `Flow` or `Stock` after the dot to label the kind of post.
