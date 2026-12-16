# simaptic-pack-bof-management

BOF management modules (community)

This is an auto-generated Empire module pack. Its modules are generated from
Empire core; do not edit them by hand. See [CONTRIBUTING.md](CONTRIBUTING.md).

- The module list is in [`pack/README.md`](pack/README.md).
- The pack is installed through Empire's module marketplace and the plugin
  registry, not by cloning this repository. See [docs/INSTALLING.md](docs/INSTALLING.md).
- The modules are for authorized security testing, red-team engagements and
  research only. See [docs/SECURITY.md](docs/SECURITY.md).

Documentation: [docs/INSTALLING.md](docs/INSTALLING.md),
[docs/SECURITY.md](docs/SECURITY.md), [CONTRIBUTING.md](CONTRIBUTING.md).

## Sources and licenses

Every vendored source under `src/<tool>/` is pinned to an upstream commit in
[`UPSTREAM.yaml`](UPSTREAM.yaml). CI rebuilds each module's `.o` from that
pinned source. Where upstream ships a LICENSE, `src/<tool>/LICENSE` carries it
verbatim; where upstream has none, `src/<tool>/NOTICE` records the author and
upstream URL + commit.

<!-- sources:start -->
| Source | Upstream | Commit | License |
|---|---|---|---|
| `src/ClipboardWindow` | [BronzeTicket/ClipboardWindow-Inject](https://github.com/BronzeTicket/ClipboardWindow-Inject) | [`b91dd51`](https://github.com/BronzeTicket/ClipboardWindow-Inject/tree/b91dd51e5dffcc545f99599bbe336fdd04abc0b2) | none |
| `src/SpawnProcess` | [NVISOsecurity/CobaltWhispers](https://github.com/NVISOsecurity/CobaltWhispers) | [`c9960d6`](https://github.com/NVISOsecurity/CobaltWhispers/tree/c9960d630b7ff80a55eb6e0a6bc27556f298292a) | MIT |
| `src/etw_patching` | [ajpc500/BOFs](https://github.com/ajpc500/BOFs) | [`870118b`](https://github.com/ajpc500/BOFs/tree/870118b1fe5224abc4f0d8b96af840a7011c84a0) | none |
| `src/injectAmsiBypass` | [sliverarmory/injectAmsiBypass](https://github.com/sliverarmory/injectAmsiBypass) | [`fb6b87b`](https://github.com/sliverarmory/injectAmsiBypass/tree/fb6b87bb7e1182c67ed4abb61c04d5198d128d13) | none |
| `src/injectEtwBypass` | [sliverarmory/injectEtwBypass](https://github.com/sliverarmory/injectEtwBypass) | [`8c3359c`](https://github.com/sliverarmory/injectEtwBypass/tree/8c3359c298388e135f9c553ec621491410894967) | GPL-2.0 |
| `src/patchit` | [sliverarmory/BOF-patchit](https://github.com/sliverarmory/BOF-patchit) | [`397e106`](https://github.com/sliverarmory/BOF-patchit/tree/397e106f8a329d1999cd35b402c054b3237374a7) | Apache-2.0 |
| `src/spawn` | [boku7/HOLLOW](https://github.com/boku7/HOLLOW) | [`af68e53`](https://github.com/boku7/HOLLOW/tree/af68e53c46422e03512fc98b2417a3a82709a622) | none |
| `src/static_syscalls_apc_spawn` | [ajpc500/BOFs](https://github.com/ajpc500/BOFs) | [`d02ee21`](https://github.com/ajpc500/BOFs/tree/d02ee21c5db16fb9504fa524f504a849afb552e5) | none |
| `src/static_syscalls_inject` | [ajpc500/BOFs](https://github.com/ajpc500/BOFs) | [`d02ee21`](https://github.com/ajpc500/BOFs/tree/d02ee21c5db16fb9504fa524f504a849afb552e5) | none |
| `src/syscalls_shellcode_injection` | [ajpc500/BOFs](https://github.com/ajpc500/BOFs) | [`a24058f`](https://github.com/ajpc500/BOFs/tree/a24058fcafb97625f6ffb03e6675ebab8b3418b4) | none |
| `src/unhook` | [rsmudge/unhook-bof](https://github.com/rsmudge/unhook-bof) | [`e33cd26`](https://github.com/rsmudge/unhook-bof/tree/e33cd26b325bb8f387a7579564799ddbb8db2f51) | BSD-3-Clause |
<!-- sources:end -->
