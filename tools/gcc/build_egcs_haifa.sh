#!/bin/bash
T=$(cd "$(dirname "$(readlink -f "$0")")" && pwd)
CONFARGS=--enable-haifa bash "$T/build_ac.sh" egcs-1.0.3a egcs-1.0.3a-haifa
grep -c "haifa-sched.o" /root/fv2gcc/build/egcs-1.0.3a-haifa/gcc/Makefile
