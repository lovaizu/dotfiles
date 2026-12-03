# Sandboxes

`sbx rm` deletes everything that lives only inside a sandbox, so a change to the dotfiles must not make the user remove a sandbox. Before you change what starts a sandbox, such as the kit in `sbx/`, `sb`, or a file that the entrypoint of a kit runs, check that each existing sandbox still starts and opens herdr with no `sbx rm`. A sandbox keeps the kit that created it, so check a sandbox of an earlier kit as well. Ask for `sbx rm` only when sbx itself requires it, such as a release of sbx that drops a kit version.
