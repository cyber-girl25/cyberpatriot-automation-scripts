#!/usr/bin/env bash

# Ensure ptrace_scope is configured

{
 l_option="kernel.yama.ptrace_scope" l_grep="${l_option//./\\.}"
l_value="(1|2|3)"
 while IFS= read -r -d $'\0' l_file; do
 grep -Poi '\h*'"$l_option"'\h*=\h*\H+\b' "$l_file" \
| grep -Pivq '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
 sed -ri '/^\s*kernel.yama.ptrace_scope\s*=/s/^/# /' "$l_file"
 done < <(find /etc/sysctl.d/ -type f -name '*.conf' -print0)
}

sysctl --system

# Ensure suid_dumpable is configured

{
 l_option="fs.suid_dumpable" l_grep="${l_option//./\\.}" l_value="0"
 while IFS= read -r -d $'\0' l_file; do
 grep -Poi '\h*'"$l_option"'\h*=\h*\H+\b' "$l_file" \
 | grep -Pivq '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
 sed -ri '/^\s*kernel.yama.ptrace_scope\s*=/s/^/# /' "$l_file"
 done < <(find /etc/sysctl.d/ -type f -name '*.conf' -print0)
}

sysctl --system

# Ensure core file size is configured

sed -ri '/^\s*[#\n\r]+\s+hard\s+core\h+([1-9][0-9]*)/s/^/# /' /etc/security/limits.conf /etc/security/limits.d/*

sysctl --system

# Ensure prelink is not installed

prelink -ua

apt purge prelink

sysctl --system

# Ensure Automatic Error Reporting is configured

apt purge apport

sysctl --system
