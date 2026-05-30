# Radiants Component Patterns

## Imports

```tsx
import {
  AppWindow,
  Button,
  Input,
  Popover,
  PopoverContent,
  PopoverTrigger,
  Switch,
  ToggleGroup,
  Toolbar,
  Tooltip,
} from '@rdna/radiants/components/core';
import { Icon } from '@rdna/radiants/icons/runtime';
```

Use the local repo's exact export surface as source of truth. If a primitive is unavailable, inspect nearby implemented components before adding a fallback.

## AppWindow Layout

```tsx
<AppWindow.Content className="flex h-full min-h-0 flex-col">
  <AppWindow.Toolbar className="shrink-0">
    <Tooltip content="Refresh">
      <Button aria-label="Refresh" size="icon">
        <Icon name="refresh" />
      </Button>
    </Tooltip>
  </AppWindow.Toolbar>
  <div className="min-h-0 flex-1 overflow-auto">...</div>
</AppWindow.Content>
```

Window contents should keep chrome and scroll regions separate. Use `min-h-0` on flex children that need to shrink and scroll.

## Controls

```tsx
<Button size="sm" variant="primary">Save</Button>
<Input value={value} onChange={(event) => setValue(event.target.value)} />
<Switch checked={enabled} onCheckedChange={setEnabled} />

<ToggleGroup.Root type="single" value={mode} onValueChange={setMode}>
  <ToggleGroup.Item value="draw">Draw</ToggleGroup.Item>
  <ToggleGroup.Item value="erase">Erase</ToggleGroup.Item>
</ToggleGroup.Root>
```

Use segmented controls for mutually exclusive modes, switches or checkboxes for binary state, sliders or inputs for numeric values, and icon buttons with tooltips for compact tools.

## Overlays

```tsx
<Popover>
  <PopoverTrigger asChild>
    <Button size="sm">Options</Button>
  </PopoverTrigger>
  <PopoverContent>...</PopoverContent>
</Popover>
```

Unmount closed interactive overlays when practical so focus does not remain inside hidden UI.

