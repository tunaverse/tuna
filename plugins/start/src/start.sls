#!tuna
(plugin start)
(import (plugins) (plugins starting))

;; Loaded only by tuna --remote, which evaluates no configuration, so an
;; ordinary start loads no client; the configuration's sources give the
;; server plugin.
(define (%remote arguments)
  (plugins:reach! '((server client)))
  (load-module! '(server client))
  ((eval 'server/client:run (environment '(server client))) arguments))

;; A Tuna started by a program of another Tuna would pass the other's
;; address on to its own children, which must reach this one or none.
(define (%forget-inherited-address!)
  ((begin (load-shared-object #f) (foreign-procedure "unsetenv" (string) int)) "TUNA_SOCKET"))

(unless (member "--remote" (command-line))
  (%forget-inherited-address!))
(plugins/starting:run!
  (list
    (list "--remote"
      "  --remote [FLAG]... [EXPR]...
                        evaluate EXPR, or standard input, in the running Tuna that TUNA_SOCKET or --to=PID
                        or --to=PATH names, print its output and values, and exit; --list lists the running
                        Tunas, --module=NAME evaluates inside a module, --wait waits for the Tuna to accept,
                        and --mcp serves the tools tuna_eval and tuna_list over MCP on standard input
"
      %remote)))
