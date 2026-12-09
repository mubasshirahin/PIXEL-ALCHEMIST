# Contributing to Pixel Alchemist

Thanks for your interest! This started as a university project, but fixes and ideas are welcome.

## Getting set up

1. Fork and clone the repo.
2. Open `PIXEL ALCHEMIST.vcxproj` in Visual Studio (see the [README](README.md#getting-started)).
3. Build **Debug | Win32** and run it from the repository root, so the asset folders resolve.

## Making a change

- Create a branch: `fix/…`, `feat/…` or `docs/…`.
- Keep each feature in its own header, following the existing pattern: globals + `show*()` + `update*()`, called from `iDraw()` in `iMain.cpp`.
- New images go in `Images/` (or `Level3/` for Level 3) as 24-bit BMP. Use black (`0`) as the transparent background for sprites drawn with `iShowBMP2`.
- Reference assets with the exact file-name case. CI warns on case-only mismatches because they break on case-sensitive file systems.
- iGraphics allows at most **10 timers**, and 9 are in use. Prefer updating from `iDraw()` when you can.
- If you change a key binding, hit box or puzzle order, update [`docs/07-controls-and-engine-reference.md`](docs/07-controls-and-engine-reference.md) and the relevant diagram in `docs/`.

## Before opening a PR

```bash
bash scripts/check-assets.sh
```

Then open a pull request using the template. **CI must pass** (asset check, cppcheck, and the Debug and Release MSBuild jobs) before a PR can be merged.

## Reporting bugs

Use the **Bug report** issue form and say which level and step it happened on.
