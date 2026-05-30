# RadOS Map

Typical standalone RadOS structure:

```text
app/                        # Next.js App Router
components/apps/            # App components
components/Rad_os/          # Desktop shell, AppWindow wrapper, taskbar, start menu
components/background/      # WebGL or wallpaper background
components/ui/              # App-local helpers, not the primary primitive library
hooks/                      # Window manager, hash routing, mobile hooks
lib/apps/catalog.tsx        # Single source of truth for app metadata
store/                      # Zustand store and slices
public/assets/              # Logos, images, fonts
public/media/               # Audio and video
```

Every app component usually receives `windowId` through the catalog app props. Inspect the current catalog type before assuming the prop shape.

Use `useWindowManager()` or the repo's equivalent shell hook for open, close, focus, minimize, and z-order behavior.

