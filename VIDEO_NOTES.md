# Step 0: Prerequisites

- A server
- Installed metamod and sourcemod
- Some programming knowledge (still could be useful without).

# Step 0.5: Dumping useful information

*Can cause instability, restart after each*
- `sm_dump_datamaps <output_file>`
- `sm_dump_netprops <output_file>`
- `sm_dump_classes <output_file>`

# Step 1: Starting the plugin

Create new `<filename>.sp` under `addons/sourcemod/scripting` (or wherever)

```sp
#include <sourcemod>

#pragma newdecls required
#pragma semicolon 1

public Plugin myinfo = {
    name = "",
    author = "",
    description = "",
    version = "1.0.0",
    url = "https://www.example.com"
};
```

# Step 2: Outline what we want

- **Activation**:
    - Check whenever spacebar is pressed
    - Check whenever a client command is sent
    - Check every frame
- **Conditions**:
    - If player is pressing space bar
    - If player is on the horse
    - If player/horse are on the ground
- **Action**:
    - Player/horse have vertical velocity applied (jump)

- **Configuration**:
    - Allow admin to enable/disable the plugin
    - Allow admin to adjust the jump height of the horses


# Step 3: Code and Debug

*Code and debug noises*

# Beyond

How to continue learning:

1. Ask for help - experience goes a long way
2. Look for code that already does what you want (including your own!)
3. Keep practicing and problem-solving
4. Apply what you learn - think about what you've learned and how else you can apply it