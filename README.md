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

1. Copy an existing post directory in `blog/` and rename it; the directory name is the post's URL slug.
2. Update the title, description, date, and article content.
3. Add the post to the lists in `index.html` and `blog/index.html`, following the rules below.
4. Commit and push. GitHub Pages publishes the changes.

### Post lists

Both lists are ordered newest first and numbered with a decreasing countdown:

- The newest post gets the number in the list's `<ol start="...">` attribute, and each older post counts down by one.
- When adding a post, increment `start` by 1 on both lists.
- Never type numbers into titles or links; the browser renders them.
- `blog/index.html` lists every post. `index.html` keeps only the 5 most recent: after inserting a new entry at the top, delete the oldest if the list now has more than 5 items. With six posts it shows 6, 5, 4, 3, 2; post 1 is omitted.

Paste this template as the first `<li>` in both lists:

```html
<li>
  <a class="post-title" href="my-new-post/">My New Post Title</a>
  <p class="post-meta"><time datetime="YYYY-MM-DD">Month D, YYYY</time> · Flow</p>
</li>
```

The `href` must point to a post directory that contains an `index.html`: use `blog/my-new-post/` in `index.html` and `my-new-post/` in `blog/index.html`. Use `Flow` or `Stock` after the dot to label the kind of post.
