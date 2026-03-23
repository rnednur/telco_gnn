FROM jupyter/datascience-notebook:latest

USER root

# Install uv
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /usr/local/bin/

WORKDIR /home/jovyan/telco_gnn

# Do NOT set UV_SYSTEM_PYTHON — uv creates an isolated .venv.
# This avoids conda/pip C-extension ABI conflicts (pyarrow → numpy → pandas cascade).

# Copy dependency manifest first for layer caching
COPY pyproject.toml uv.lock ./

# Install all dependencies into .venv
RUN --mount=type=cache,target=/root/.cache/uv \
    uv sync --no-install-project

# Copy the rest of the project
COPY . .

# Install the project itself (editable)
RUN --mount=type=cache,target=/root/.cache/uv \
    uv sync

# Register .venv as a Jupyter kernel — completely separate from conda Python
RUN .venv/bin/python -m ipykernel install \
    --name telco_gnn \
    --display-name "Python (telco_gnn)" \
    --prefix /opt/conda

RUN chown -R jovyan:users /home/jovyan/telco_gnn

USER jovyan

EXPOSE 8888
