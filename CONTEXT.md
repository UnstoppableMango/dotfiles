# dotfiles

One user's home environment, and the looks applied across its apps.

## Theming

**Theme**:
A named look, such as radeon-neon, made of a Palette and an optional Backdrop.
_Avoid_: skin, color scheme

**Palette**:
A Theme's named colors, the one source that every Target reads.
_Avoid_: colors file, scheme

**Backdrop**:
A Theme's background art, such as radeon-neon's neon skyline.
_Avoid_: wallpaper, scene

**Target**:
An app that a Theme is applied to, such as Claude Desktop, Brave or Zen Browser.
_Avoid_: integration, port

**Mod**:
A package that changes Claude's own interface, installed through Claude Code; the radeon-neon Mod applies the radeon-neon Theme to its Claude Desktop Target.
_Avoid_: plugin, theme

**Kit**:
A library that ships a Theme to other people's pages, such as a web component library; unlike a Target, it is not an app of this home.
_Avoid_: Target, design system
