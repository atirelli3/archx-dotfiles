# tuios with no args opens the main session (home/work/tool); with args it is plain tuios.
tuios() { (( $# )) && command tuios "$@" || tuios-start; }
