# Steam Deck Setup
Scripts for prepping a steam deck for daily driving. 

## Preconditions
- distrobox is available

Aside from flatpak.sh which sets up useful steam deck os apps, other scripts should be run in a distrobox image.
I've chosen to install coding related applications and dependencies in an ubuntu image, but it should be possible to run similar scripts for other linux flavours.

## Other Useful Guides / Context
- https://distrobox.it/posts/integrate_vscode_distrobox/
- https://medium.com/@tiago.blobao/using-steam-deck-as-development-pc-06f6df15c0e5
    - Back when distrobox didn't come out of the box for steam os, you had to unlock the read-only mode of the fs to install packages with the understanding that anything outside of /home/deck would get wiped on os updates.
    - With distrobox we can bypass the immutable fs problem altogether.


