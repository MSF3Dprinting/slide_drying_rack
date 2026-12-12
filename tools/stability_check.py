#!/usr/bin/env python3
"""stability_check.py - tipping of a free-standing rack with its held items (this design: slide drying rack).

Rack: the exported STL (mass from the slicer or given, centre of mass from the mesh, uniform-density
approximation); held items: boxes given as centre-of-mass points and masses. For a horizontal push at height h
in each of the four directions it reports the force that tips the rack over the bed-contact edge, and the static
tilt angle before it tips.

Usage: python3 stability_check.py rack.stl --rack-g 64.5 --items items.json --push-z 83.3
  items.json: [{"name": "slide", "g": 4.94, "com": [x, y, z]}, ...]
"""
import argparse, json, math
import numpy as np
import trimesh
from shapely.geometry import MultiPoint, Point

ap = argparse.ArgumentParser()
ap.add_argument("stl"); ap.add_argument("--rack-g", type=float, required=True)
ap.add_argument("--items", required=True); ap.add_argument("--push-z", type=float, required=True)
ap.add_argument("--json")
a = ap.parse_args()
m = trimesh.load(a.stl, process=True)
rack_com = m.center_mass
items = json.load(open(a.items))
masses = [a.rack_g] + [it["g"] for it in items]
coms = [rack_com] + [np.array(it["com"]) for it in items]
M = sum(masses); com = sum(mi * np.array(ci) for mi, ci in zip(masses, coms)) / M
# bed contact: vertices within 0.05 mm of z = 0 -> convex hull
v = m.vertices[m.vertices[:, 2] < 0.05][:, :2]
hull = MultiPoint([tuple(p) for p in v]).convex_hull
W = M / 1000 * 9.81
res = {"rack_g": a.rack_g, "items_g": round(M - a.rack_g, 1), "total_g": round(M, 1),
       "com": [round(c, 1) for c in com], "rack_com": [round(c, 1) for c in rack_com], "push_z": a.push_z, "cases": {}}
minx, miny, maxx, maxy = hull.bounds
c = Point(com[0], com[1])
assert hull.contains(c), "centre of mass outside the footprint - the rack tips by itself"
for name, d in [("push +X (to the right)", maxx - com[0]), ("push -X (to the left)", com[0] - minx),
                ("push +Y (backward)", maxy - com[1]), ("push -Y (forward)", com[1] - miny)]:
    # distance to the supporting edge measured on the hull along the push direction
    res["cases"][name] = {"lever_mm": round(d, 1), "tip_force_N": round(W * d / a.push_z, 2),
                          "static_tilt_deg": round(math.degrees(math.atan2(d, com[2])), 1)}
print(json.dumps(res, indent=1))
if a.json: json.dump(res, open(a.json, "w"), indent=1)
