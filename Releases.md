# 0.1.1

- Cache Lua modules as they are used so later starts can load compiled code. Outdated or unreadable caches are rebuilt automatically.

For manual updates, remove old .luac files before copying the new scripts.

***

# 0.1.0

First release of Ethos Gauges.

- Gauge widget with six types: arc, half arc, ring, horizontal bar, vertical bar and needle dial
- Any source, with a min/max range pre-filled from the source
- Fill color, source name and min/max labels configurable per slot
- Settings saved per widget slot in the model
- English and German

***

<!--
How this file is used: the release and snapshot workflows take the section
whose heading is exactly "# <version>" (the tag without its release/ or
snapshot/ prefix) and use it as the GitHub release notes and the
ethos_lua_manifest.json release notes shown in FrSky Suite. Add the new
section at the top BEFORE pushing the tag. "***" ends a section.
-->
