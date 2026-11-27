# 360 Galaxy

![screenshot](https://raw.githubusercontent.com/dudedagger42/solidcraft-galaxy/v3.0.1/screenshots/effect.png)

A wrap-around galaxy picture behind your model in SolidCraft. It is a 360-degree
panorama of stars that turns with the camera: orbit and the sky turns with you, while
zoom and pan leave it where it is. Version 3.0.0 is the SolidCraft plugin port of the
360 galaxy look from the 0.48 all-in-one build.

## Install

1. Download `galaxy-3.0.2.zip`.
2. In SolidCraft, open Preferences > Plugins > Install plugin... and pick the `.zip`.
3. Turn it on with the check box on its card, "Background effect: 360 galaxy".

Needs SolidCraft 0.49.1 or newer.

## Settings

This version has no sliders. The galaxy picture is fixed and is not animated.

## What differs from the 0.48 all-in-one version

- It is a background shader in the plugin system, not a built-in effect, so it is switched on from the plugin card.
- The sky is drawn in the 3D view only (which covers nearly the whole window), not window-wide behind docked panels.
- Liquid Craft's glass panels see the galaxy through the plugin's backdrop sampling, not through the all-in-one's built-in glass path.
- The picture is loaded when the effect is first chosen, so there is a brief moment of plain background before it appears.

## License

MIT. See `LICENSE`.
