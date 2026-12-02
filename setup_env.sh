VENV_DIR=".venv"
PYTHON="${PYTHON:-python3}"

if [ ! -f "$VENV_DIR/bin/activate" ]; then
    rm -rf "$VENV_DIR"
    "$PYTHON" -m venv "$VENV_DIR"
fi

# shellcheck disable=SC1091
source "$VENV_DIR/bin/activate"

pip install --upgrade pip
pip install -r requirements.txt

echo
echo "Done. Activate with: source $VENV_DIR/bin/activate"

# echo "export WASM2OBV=$PWD; source $PWD/wasm2obv.env;" > ~/wasm2obv.env

# install_str="
# source ~/wasm2obv.env
# "

# echo "$install_str" >> ~/.bashrc
# echo "$install_str" >> ~/.zshrc
