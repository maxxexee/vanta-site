# vanta-site

The site at https://vanta-mobile.xyz: the marketing page at `/`, and the wallet
it links to under `/app/`.

`index.html` is the page and is served as it is. `app/` is the wallet, which is
built in [maxxexee/vanta-mobile][app] and published there as the `web-build`
release asset. `scripts/build-site.sh` downloads that asset, so this repository
never rebuilds the app and never holds a copy that could go stale.

Brimble applies `brimble.toml` on every push.

```sh
sh scripts/build-site.sh   # dist/index.html and dist/app/index.html
```

[app]: https://github.com/maxxexee/vanta-mobile
