#include <sourcemod>
#include <sdktools>
#include <sdktools_hooks>

#pragma newdecls required
#pragma semicolon 1

public Plugin myinfo = {
    name = "Horse Jump",
    author = "Scarfy",
    description = "Allows players to jump while riding horses.",
    version = "1.0.0",
    url = "https://www.example.com"
};

#define MAX_PLAYERS 128
#define COOLDOWN_TIME 0.5

ConVar g_enabled;
ConVar g_jumpHeight;

/* Cooldown Logic */
float g_cooldown[MAX_PLAYERS + 1];

public void OnClientPutInServer(int client) {
    g_cooldown[client] = 0.0;
}

public void OnMapStart() {
    for (int i = 1; i <= MAX_PLAYERS; i++) g_cooldown[i] = 0.0;
}

public void OnEnableUpdate(ConVar enabled, const char[] oldValue, const char[] newValue) {
    for (int i = 1; i <= MAX_PLAYERS; i++) g_cooldown[i] = 0.0;
}

public void OnPluginStart() {
    g_enabled = CreateConVar("horsejump_enabled", "1", "Enables the horse jump plugin.");
    g_jumpHeight = CreateConVar("horsejump_jumpheight", "350.0", "Vertical velocity applied to the horse when jumping.");

    HookConVarChange(g_enabled, OnEnableUpdate);

    for (int i = 1; i <= MAX_PLAYERS; i++) g_cooldown[i] = 0.0;
}

public Action OnPlayerRunCmd(int client, int& buttons, int& impulse, float vel[3], float angles[3], int& weapon, int& subtype, int& cmdnum, int& tickcount, int& seed, int mouse[2]) {
    // https://sm.alliedmods.net/new-api/sdktools_hooks/OnPlayerRunCmd
    // "Called when a clients movement buttons are being processed"
    // Added "#include <sdktools_hooks>" at the top

    // Is horse jumping enabled
    if (!g_enabled.BoolValue) return Plugin_Continue;

    // Is player pressing space
    if (!(buttons & IN_JUMP)) return Plugin_Continue;

    // Is the entity valid
    if (!IsValidEntity(client)) return Plugin_Continue;
    
    // Is entity a client
    // entity -1 is invalid | 0 is world | 1 -> MaxClients are clients | MaxClients + 1 -> max entities (often 2048) are rest 
    if (client < 1 || client > MaxClients) return Plugin_Continue;

    // Client is currently playing
    if (!IsClientInGame(client)) return Plugin_Continue;

    // Is the player on a horse?
    bool onHorse = GetEntProp(client, Prop_Send, "m_bOnHorse") != 0;
    if (!onHorse) return Plugin_Continue;

    // Is the player touching the ground?
    int groundEnt = GetEntPropEnt(client, Prop_Data, "m_hGroundEntity");
    if (groundEnt == -1) return Plugin_Continue;

    // Is the cooldown still active
    float time = GetGameTime();
    if (g_cooldown[client] > time) return Plugin_Continue;

    // Update cooldown
    g_cooldown[client] = time + COOLDOWN_TIME;

    // Apply jump velocity
    float playerVel[3] = {0.0, ...};
    playerVel[2] = g_jumpHeight.FloatValue;
    SetEntPropVector(client, Prop_Data, "m_vecBaseVelocity", playerVel);

    return Plugin_Handled;
}