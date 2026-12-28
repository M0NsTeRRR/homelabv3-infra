# Diagrams

D2 sources. `diagrams/build-diagrams.sh` renders them into `docs/assets/diagrams/<name>_{light,dark}.svg`
(git-ignored; run locally and by the `Documentation` workflow).

Third-party logos are **remote URLs** (see `vars.icons` in the `.d2` file): D2 downloads and embeds
them in the SVG at render time. They are trademarks, so they are never stored in this repository,
and a dead URL makes the build fail instead of silently dropping a logo.

Use a diagram in the docs with:

```md
![Diagram](../assets/diagrams/<name>_light.svg#only-light){ loading=lazy }
![Diagram](../assets/diagrams/<name>_dark.svg#only-dark){ loading=lazy }
```
