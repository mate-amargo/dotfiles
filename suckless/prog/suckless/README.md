# How to use these dotfiles with suckless tools

[Suckless tools](https://suckless.org/) are meant to be configured by
(re-)compiling the source code, so instead of config files, I'll store the
patches needed to "configure" the code the way I want to.

## The general workflow

Clone the repos to `~/prog/suckless/<project>`, e.g.:

```console
~ $ cd ~/prog/suckless
~/prog/suckless $ git clone https://git.suckless.org/dwm
```

Check out a branch for our custom things:

```console
~/prog/suckless $ cd dwm
~/prog/suckless/dwm $ git checkout -b mate-amargo
```

Make sure that our HEAD points to where we started applying patches with:

```console
~/prog/suckless/dwm $ git reset --hard $(cat ~/prog/suckless/patches/dwm/VERSION)
```

Then, apply all the patches from `~/prog/suckless/patches/<project>/*.patch`, e.g.:

```console
~/prog/suckless/dwm $ git am ~/prog/suckless/patches/dwm/*.patch
```

And that's it, compile and install.

## Pulling in changes from the suckless upstream

To update the patches, first fetch the upstream changes:

```console
~/prog/suckless/dwm $ git checkout mate-amargo
~/prog/suckless/dwm $ git fetch
~/prog/suckless/dwm $ git reset --hard origin/master
```

Then, re-apply the patches

```console
~/prog/suckless/dwm $ git am ~/prog/suckless/patches/dwm/*.patch
```

Resolve any conflicts that may appear.
Here `git am --show-current-patch=diff | git apply --reject` can be helpful to
apply patches that fail and fix things by hand.

Once everything is applied, remove the old patches, and generate the new ones (see the next section).

## (Re)Generating patches

To generate the patches, run:

```console
~/prog/suckless/<project> $ git format-patch origin/master..HEAD -o ~/prog/suckless/patches/<project>
```

When re-generating patches, make sure to remove the old ones, in zsh, you can do it easily like this:

```console
~/prog/suckless/dwm $ rm -rf ../patches/${PWD:t}/*.patch && git format-patch origin/master..HEAD -o ../patches/${PWD:t}
```

Lastly, make sure to update the base pointer for the patches, with:

```console
~/prog/suckless/dwm $ git rev-parse origin/master > ~/prog/suckless/patches/dwm/VERSION
```

If you used a reference other than `origin/master`, like say a tag, make sure
to do the `git format-patch` command using that, and to also export it to the
`VERSION` file.

## Upstream patches

I keep upstream patches under `~/prog/suckless/patches/<project>/upstream/*.diff`,
those are not under version control since you can just download them from
suckless's website. I do keep, under version control, the file
`~/prog/suckless/patches/<project>/upstream/patches.md` to keep track of which
patches I've applied along with some notes.
