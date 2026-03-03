## nvmeof-utils: Utilities for testing NVMeoF boot

This is a collection of tools for working with and testing NVMeoF boot under
Linux.

Currently there are 2 utilities for examing and manipulating OVMF variable
stores ("firmware volumes"), which are used to store UEFI settings
persistently on qemu virtual machines with EDK2 / OVMF firmware
(`OVMF_VARS.fd`).

## Building

Type `make` to build the tools.

## `ovmf_vars_dump`

This tool read `OVMF_VARS.fd` and print the values of the variables
that are relevant for booting over NVMeoF.
```
ovmf_vars_dump [-v] OVMF_VARS.fd
```
The `-v` option causes the tool to dump all variables it finds.

## `ovmf_vars_set`

This tool reads a file with NVMeoF attempt configuration parameters and
writes them to an OVMF variable store, modifying it in place.
```
ovmf_vars_set OVMF_VARS.fd ConfigSingleAttemptDhcp
```

The configuration file format is documented in
[SetAttemptHelp.txt](https://github.com/timberland-sig/edk2/blob/timberland_1.0_final/NetworkPkg/Application/NvmeOfCli/SetAttemptHelp.txt). Sample
config files can be found in the
[SampleConfigs](https://github.com/timberland-sig/edk2/tree/timberland_1.0_final/NetworkPkg/Application/NvmeOfCli/SampleConfigs)
directory of the timberland EDK2 source tree.

After setting the configuration variables with `ovmf_vars_set`, the system
should be able to boot directly from NVMeoF.
