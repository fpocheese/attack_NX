# attack_NX env-server branch

Server-side V71 half-in-the-loop environment.

This branch runs the simulation environment, defenders, aircraft dynamics,
observation masking, hit/kill logic, and terminal PN action wrapper. Offensive
policies run on separate NX machines from the `agent*-policy` branches.

Example fixed-scenario server command:

```bash
python hil_v71_split/hil_env_server.py \
  --case 6v6 --host 0.0.0.0 --port 5500 \
  --fixed-initial-npz initial_scenarios/6v6_trajectory_data.npz \
  --out /tmp/v71_hil_6v6_summary.json
```

Use `caseB_seed50042_torch1_trajectory_data.npz`, `6v6_trajectory_data.npz`, or
`8v8_trajectory_data.npz` as the fixed initial scenario source.
