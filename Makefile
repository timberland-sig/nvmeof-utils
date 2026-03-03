# SPDX-License-Identifier: BSD-2-Clause-Patent
# Copyright (c) 2026, SUSE LLC

EXES := ovmf_vars_dump ovmf_vars_set
CFLAGS ?= -g -O2 -Wall -Werror

default: $(EXES)

%: %.c
	$(CC) $(CFLAGS) -o $@ $<

clean:
	rm -f $(EXES)
