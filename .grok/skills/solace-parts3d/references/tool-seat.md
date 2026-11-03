# Grip socket law — `tool_seat` (step 1)

Owner: `solace-parts3d` (meshes) + `solace-rig` (sockets). Open last-harvest + makers first.

This pass is the **shared mount contract**. Not hold profiles, not battle-stance art, not new body shells, not shoulder/foot sit sliders.

## Names (exact)

```
wrist_* → weapon_mount_* → gripper_* → tool_seat → <tool mesh>
```

- `gripper_L` / `gripper_R` — universal clamp shells. Always on. Asymmetric ok.
- `tool_seat` — empty child of **that** gripper. Same name both sides. Find via parent (`gripper_R.getObjectByName("tool_seat")`), not a global unique name.
- Tool groups stay named `weapon` / `weapon_L` / `scythe` / `saw` / `cannon` / `shield` as today.

## Seat pose

`tool_seat` sits at the **palm clamp center** — the gap between palm pad and fingers, where a handle should rest.

Keep existing sit. Do not invent new gold numbers this pass.

| Sit | Drives |
|-----|--------|
| `gripScale` `gripWidth` `fingerLen` | clamp size |
| `holdAngle` | gripper aim |
| `weaponSeat` | `tool_seat` offset along the palm (gold **0.04**) |

Optional Bay-only gizmo: tiny axes or bead on `tool_seat`, `userData.bayDebug = true`. Drop / play hides it (`setBonesVisible` false is fine if the gizmo is tagged `bayDebug` and Drop walks it off).

## Tool origins

Re-author every current hand tool so **local 0,0,0 is the grip point**:

| Tool | Origin | Held-forward at identity |
|------|--------|--------------------------|
| scythe | center of the held snath span (gold `grip` 0.42 along the pole, not ferrule, not tip) | pole along seat +X (across the palm), crescent out (+Z) |
| saw | center of the hilt grip span | blade away from the wrist, teeth readable |
| cannon | grip on the tube (forearm-hold), **not** muzzle | barrel along seat +Z (forward) |
| shield | handle / grip on the **back** of the slab, **not** face center | face outward from the palm |

Identity parent = position `0,0,0`, rotation `0,0,0`, scale `1`.

Strip ad-hoc tool offsets that were hiding bad origins (example from old kit: `slab.rotation.set(-1.05, …)`, `pole.rotateX(0.38)` after a mount-to-mount basis). Arm rest poses (`restOf` / farmer-cut) stay — those are stance, not seat.

Two-hand scythe: **one** mesh, parented to **R** `tool_seat` at identity. Left gripper may aim its clamp at the pole axis. Do not rotate the scythe off identity to span `weapon_mount_L`.

## Parent in `buildWanzer`

```
always: wrist → weapon_mount → buildGripper (adds tool_seat)
if tool on that hand: tool_seat.add(buildWeapon(...)) with identity
scythe: only R mesh; L gripper still on
cannon: still has a gripper; gun is not the hand
```

Remove per-kind gripper modes (`"pole"` / `"hilt"` / `"slab"`) if they still exist — universal shell only. Sit sliders already reshape the clamp.

## Verify (Bay)

handR: scythe, saw, cannon. handL: scythe (shared), shield. Handle visibly through the clamp. No systematic float behind the wrist. Swing / Turn keeps the tool glued to `tool_seat`.

If one tool is still a few degrees off after correct origins — **leave it**. That is step 2 (hold profiles).

## Must not

- Empty hands
- Dressed-Solace default
- Breaking `gripScale` / `gripWidth` / `fingerLen` / `holdAngle` / `weaponSeat`
- Arm shells past the grip
- Moving Gasket off `gasket_mount` or ¼-grid
- Per-weapon pitch/roll tables in this pass
