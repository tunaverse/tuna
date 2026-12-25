# start

Starts Tuna through the kernel's `(plugins starting)`, which reads the command line and has the plugin manager install and load what the configuration reaches, and adds the one flag of Tuna's own, `--remote`, which evaluates in a running Tuna.

start and `plugins` load before the configuration is read, so no line in it replaces them; `tuna --start=FOLDER` loads start from FOLDER instead, and the program gives what FOLDER does not hold.
