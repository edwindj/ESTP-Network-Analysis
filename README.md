# ESTP-NetworkAnalysis

Requirements: 

- a working python3 environment >= 3.12
- installed requirements.txt

## Users of `uv`

```sh
# in project directory
uv init

# this will create an .venv environment with the necessary packages
uv add -r assignments/requirements.txt
```

## Users of `pip`

```sh
# in project directory
python3 -m venv .venv
source .venv/bin/activate

# Install the required packages
pip install -r requirements.txt
```

## Editors

Possible enviroments are:

- jupyterlab

After activating the environment

```sh
jupyter-lab
``` 
