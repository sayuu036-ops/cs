#!/bin/bash


LNX=/home/gara/cs/linux-7.4
cd / 	
find  $LNX                                                                \
	-path "$LNX/arch/*" ! -path "$LNX/arch/x86*" -prune -o               \
	-path "$LNX/tmp*" -prune -o                                           \
	-path "$LNX/Documentation*" -prune -o                                 \
	-path "$LNX/scripts*" -prune -o                                       \
	-path "$LNX/drivers*" -prune -o                                       \
	-name "*.[chxsS]" \
	-exec realpath {} + \
	| sort -u \
	> $LNX/../cscope.files

cd $LNX/..
cscope -b -q -k 2>&1 | tee $LNX/../cscope.result

# -b	Build the cross-reference only.
# -k	``Kernel  Mode'',  turns  off  the  use  of the default include dir (usually
# 	/usr/include) when building the database, since kernel source  trees  gener‐
# 	ally do not use it.
# -q	Enable fast symbol lookup via an inverted index. This option  causes  cscope
# 	to    create   2   more   files   (default   names   ``cscope.in.out''   and
# 	``cscope.po.out'') in addition to the normal database. This allows a  faster
# 	symbol  search  algorithm that provides noticeably faster lookup performance
# 	for large projects.
