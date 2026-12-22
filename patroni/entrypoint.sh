#!/bin/bash

chmod 0750 "$DATA_DIR"

exec patroni "$@"
