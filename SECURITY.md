# Security Policy

Pixel Alchemist is an offline, single-player desktop game. It makes no network connections, stores no personal data and only reads its own asset files.

## Supported versions

Only the latest commit on `main` is maintained.

## Reporting a vulnerability

If you find a security problem (for example, in the bundled third-party libraries or the CI workflow), please **do not open a public issue**. Report it privately through GitHub's [private vulnerability reporting](https://github.com/mubasshirahin/PIXEL-ALCHEMIST/security/advisories/new) instead.

Please include the affected file, steps to reproduce and the impact. You can expect an initial reply within a week.

## Bundled binaries

`GLUT32.DLL`, `glut32.lib`, `Glaux.lib`, `GLU32.LIB`, `OPENGL32.LIB` and `glui32.lib` are the standard libraries distributed with the AUST iGraphics course template. They are committed so the project builds offline.
