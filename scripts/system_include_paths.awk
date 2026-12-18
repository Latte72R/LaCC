/^#include <\.\.\.> search starts here:$/ { paths = 1; next }
/^End of search list\.$/ && paths { done = 1; exit }
paths {
  sub(/^[[:space:]]+/, "")
  sub(/ \(framework directory\)$/, "")
  if (!length) next
  print
  count++
}
END {
  if (!done || !count) {
    print "Failed to detect system include paths" > "/dev/stderr"
    exit 1
  }
}
