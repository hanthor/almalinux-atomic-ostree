# Manifests for Fedora Remix Bootable Container images

Manifests used to build Fedora Remix Bootable Container images.

This repo is currently setup as a set of `rpm-ostree` manifests (see the
[Treefile reference](https://coreos.github.io/rpm-ostree/treefile/)). See
[issue#3](https://github.com/ublue-os/fedora-remix/issues/3) for the planned
work to rework this on top of the bootc "from scratch" flow.

## How to use, projects goals and scope, documentation

Coming soon.

## How to build

Pull repository and update submodules:

```
git clone https://github.com/ublue-os/fedora-remix.git
cd fedora-remix
git submodule update --init
```

Build an image:

```
just compose gnome
just compose kde
just compose kde-mobile
just compose sway
just compose budgie
just compose cosmic
just compose base
```
