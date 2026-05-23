# Three Faces and a Horse — GitHub Pages deploy

Public deploy folder for the Art Basel piece. **This folder is its own git repo, separate from `hhg_cortex_v1`.** GH Pages serves `index.html` from the repo root.

## Live URL

**https://lepetittruffier.github.io/three-faces-and-a-horse/**

## Figma Sites iframe embed

```html
<iframe
  src="https://lepetittruffier.github.io/three-faces-and-a-horse/"
  width="100%"
  height="100%"
  style="border:0;display:block;"
  allowfullscreen></iframe>
```

In Figma Sites: Insert → Embed → paste the URL or use Custom HTML with the iframe above.

## Updating

Source of truth lives at `../deliverables/triple-portrait.html`. Don't edit `index.html` directly. To redeploy after editing the source:

```bash
bash work/projects/three-faces-and-a-horse/deploy/SHIP.sh
```

Or just from inside the deploy folder:

```bash
./SHIP.sh
```

GH Pages rebuild lands in ~30-60s after push.

## Initial setup (already done — for reference)

```bash
cd work/projects/three-faces-and-a-horse/deploy
git init -b main
git add .
git commit -m "initial: art basel triple-portrait"
gh repo create three-faces-and-a-horse --public \
    --description "Wireframed 3D charcoal triple-portrait + horse — Art Basel" \
    --source . --remote origin --push
gh api repos/lepetittruffier/three-faces-and-a-horse/pages \
    -X POST -f source[branch]=main -f source[path]=/
```
