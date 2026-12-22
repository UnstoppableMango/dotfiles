# dotfiles

One user's home environment, and the looks applied across its apps.

## Theming

**Theme**:
A named look, such as radeon-neon, made of a Palette, an optional Backdrop and optional Assets.
_Avoid_: skin, color scheme

**Palette**:
A Theme's named colors, the one source that every Target reads.
_Avoid_: colors file, scheme

**Backdrop**:
A Theme's background art, such as radeon-neon's neon skyline.
_Avoid_: wallpaper, scene

**Asset**:
A Theme's file beyond its colors and Backdrop, such as a sound, a font or an icon set, read only by the Renderers that understand it.
_Avoid_: resource, extra

**Target**:
An app that a Theme is applied to, such as Claude Desktop, Brave or Zen Browser.
_Avoid_: integration, port

**Renderer**:
A repository that applies any Theme to one family of Targets, such as `design/browsers` for Brave and Zen Browser.
_Avoid_: adapter, integration, Component

**Mod**:
A package that changes Claude's own interface, installed through Claude Code; the radeon-neon Mod applies the radeon-neon Theme to its Claude Desktop Target.
_Avoid_: plugin, theme

**Kit**:
A library that ships a Theme to other people's pages, such as a web component library; unlike a Target, it is not an app of this home.
_Avoid_: Target, design system

**Installed**:
A Theme or Mod is Installed for a Target when Nix has set it up for that Target on a machine; a Theme Installed for Zen is not Installed for Brave.
_Avoid_: enabled

**On**:
A Theme is On when its Target draws it, and Off otherwise; for Claude a command switches it, while Brave and Zen have no switch, so for them Installed means On.
_Avoid_: active, applied
