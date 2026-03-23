# telco_gnn

**TM Forum Catalyst C26.0.965 — Business-Aware GNN-Healing Networks**
*DTW 2026 Copenhagen — Branch A PoC*

> "Same fault. Different response."

---

## What This Is

A proof-of-concept implementation of the GNN-based fault detection and business-intent prioritisation pipeline described in TM Forum Catalyst project **C26.0.965**.

**Champions:** Verizon, Telefónica, Vodafone, Omantel
**Participants:** Tech Mahindra, Google Cloud, Makman

### Branch A — RAN Silent Degradation

Demonstrates detection of antenna tilt drift in a RAN network without triggering any static threshold alarm, followed by business-intent-driven remediation prioritisation.

**90-second demo pipeline:**

| Phase | Time | What it shows |
|---|---|---|
| DETECT | 0–15s | Z-score detects sub-threshold fault — NMS dashboard still GREEN |
| ANALYZE | 15–30s | GraphSAGE GNN traverses RAN topology, localises root cause to Sector A |
| PRIORITIZE | 30–60s | Business intent utility reverses default priority — TransitHub P10, Residential P2 |
| INTERACT | 60–90s | Live profile change recalculates priority; TURTLE intent expression shown |

---

## Architecture

```
city2graph.fixed_radius_graph()    ← RAN neighbour topology (3 km radius)
        ↓
city2graph.gdf_to_pyg()            ← GeoDataFrame → PyTorch Geometric Data
        ↓
RAN_AnomalyGNN (GraphSAGE × 3)    ← Cross-cell anomaly detection (IG1373F)
        ↓
Business Intent Utility Engine     ← cellProfileWeight × density × serviceImpact
        ↓
TURTLE Intent Expression           ← tio:BusinessIntent (TR291I extension)
        ↓
TMF702 via WNR                     ← Vendor-agnostic execution (planned)
```

**Standards references:** IG1373F, IG1418, TMF921, TMF702, GB1523A, TR291I

---

## Quick Start

### Docker (recommended)

```bash
docker compose up -d --build
```

Open Jupyter at `http://localhost:8888` (no token required).

In the kernel picker, select **"Python (telco_gnn)"** — this is the isolated venv kernel
that contains city2graph, PyTorch, and PyG, separate from the conda base image.

Open `notebooks/ran_fault_gnn_c26_0_965.ipynb` and run all cells.

### Local (uv)

```bash
uv sync
uv run jupyter lab
```

Select the **"Python (telco_gnn)"** kernel and open the notebook.

---

## Notebooks

| Notebook | Branch | Status |
|---|---|---|
| `ran_fault_gnn_c26_0_965.ipynb` | A — RAN silent degradation (antenna tilt drift) | Complete |
| `core_fault_gnn_branch_b.ipynb` | B — Core fault (HSS saturation) | Planned |
| `core_stability_branch_c.ipynb` | C — Core stability (vDU CPU steal) | Planned |

---

## Dependencies

- [city2graph](https://github.com/c2g-dev/city2graph) — geospatial graph construction
- [PyTorch Geometric](https://pyg.org/) — GraphSAGE GNN
- [GeoPandas](https://geopandas.org/) — spatial data
- [matplotlib](https://matplotlib.org/) — visualisation

---

## Licence

Apache 2.0
