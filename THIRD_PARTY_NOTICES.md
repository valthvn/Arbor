# Third-party notices

Arbor is a hard fork of [Zeron](https://github.com/zeronsh/zeron) (by Wing and contributors, MIT License; starting from `0.3.39`, commit `1b961e6`). See [ADR 0001](docs/adr/0001-hard-fork-of-zeron.md) and `LICENSE`.

Arbor's own source code is licensed under the terms in `LICENSE`. Bundled third-party components retain their respective licenses and notices.

| Component | Version | License | Source |
| --- | --- | --- | --- |
| mermaid-rs-renderer | 0.3.1 | MIT | https://github.com/1jehuang/mermaid-rs-renderer |

## Symbols

Arbor bundles the SVG icon set and filename/folder associations from
[Symbols](https://github.com/miguelsolorio/vscode-symbols/tree/296ef1b62287fb2315cb5651e552e09e8c8e1de8).
Symbols is MIT licensed. The complete upstream license and copyright notice is
retained at `apps/zgx/ui/assets/icons/files/LICENSE.symbols`.

## Math fonts

zatex (`crates/zatex`) bundles unmodified math fonts for rendering LaTeX
(`bundled` feature). Each font's license and copyright notice is retained
beside it in `crates/zatex/fonts/`: the SIL Open Font License 1.1 (`OFL-*.txt`)
or the GUST Font License (`GUST-FONT-LICENSE.txt`, LPPL 1.3c).

| Font | Version | License | Source |
| --- | --- | --- | --- |
| Fira Math | 0.3.4 | OFL-1.1 | https://github.com/firamath/firamath |
| STIX Two Math | 2.13 | OFL-1.1 | https://github.com/stipub/stixfonts |
| New Computer Modern Math (Book) | 8.1.1 | GUST Font License | https://ctan.org/pkg/newcomputermodern |
| Libertinus Math | 7.051 | OFL-1.1 | https://github.com/alerque/libertinus |
| TeX Gyre Pagella Math | 1.632 | GUST Font License | https://ctan.org/pkg/tex-gyre-math |
| Euler Math | 0.75 | OFL-1.1 | https://ctan.org/pkg/euler-math |

## Bundled theme palette adaptations

Arbor includes manually curated palette adaptations derived from the projects
below. The source repository and exact audited revision are also embedded in
each resolved theme variant. These projects are not affiliated with or endorsed
by Arbor. Their names identify the corresponding palette adaptations.

| Theme project | Audited revision | License and upstream notice |
| --- | --- | --- |
| Visual Studio Code Dark+/Light+ | `e33d147d4c0fa65ce17cb73ec9d798f064b4bf1f` | [MIT](https://github.com/microsoft/vscode/blob/e33d147d4c0fa65ce17cb73ec9d798f064b4bf1f/LICENSE.txt) |
| Catppuccin for VS Code | `befc9e6fc41980f4241408f7049755d47c06ff45` | [MIT](https://github.com/catppuccin/vscode/blob/befc9e6fc41980f4241408f7049755d47c06ff45/LICENSE) |
| Tokyo Night VS Code Theme | `7c0f11eaef322f293621ca7befe462214b7ea468` | [MIT](https://github.com/tokyo-night/tokyo-night-vscode-theme/blob/7c0f11eaef322f293621ca7befe462214b7ea468/LICENSE.txt) |
| Dracula for Visual Studio Code | `1b9ecf4d7e0c8cc2e2e890a7a41ad1db5fff1e6c` | [MIT](https://github.com/dracula/visual-studio-code/blob/1b9ecf4d7e0c8cc2e2e890a7a41ad1db5fff1e6c/LICENSE) |
| GitHub VS Code Theme | `cd78e5e4e7bcf132a6f428ae0f32264bb1b729cf` | [MIT](https://github.com/primer/github-vscode-theme/blob/cd78e5e4e7bcf132a6f428ae0f32264bb1b729cf/LICENSE) |
| Ayu for VS Code | `444ef92911cb75c3933c8003e3a7c79b6b6c914f` | [MIT](https://github.com/ayu-theme/vscode-ayu/blob/444ef92911cb75c3933c8003e3a7c79b6b6c914f/LICENSE) |
| Gruvbox Theme | `ca3b8ad203e84a884ca33fb84b5795cf43032709` | [MIT](https://github.com/jdinhify/vscode-theme-gruvbox/blob/ca3b8ad203e84a884ca33fb84b5795cf43032709/LICENSE) |
| Rosé Pine for VS Code | `d8f5ebe8e096fa833e997c07eb7685ee1677a4ba` | [MIT](https://github.com/rose-pine/vscode/blob/d8f5ebe8e096fa833e997c07eb7685ee1677a4ba/LICENSE) |
| Nord Visual Studio Code | `8ead09822c02d0d49d0f764104505e5a34d3689f` | [MIT](https://github.com/nordtheme/visual-studio-code/blob/8ead09822c02d0d49d0f764104505e5a34d3689f/license) |
| One Dark Pro | `e6ccf638d5b69aa38cd1005edb0ee7ba7ef6fedc` | [MIT](https://github.com/Binaryify/OneDark-Pro/blob/e6ccf638d5b69aa38cd1005edb0ee7ba7ef6fedc/LICENSE.txt) |
| Atom One Dark Theme | `a8be970644982221f9b61fb1c4b3da74b4beab79` | [MIT](https://github.com/akamud/vscode-theme-onedark/blob/a8be970644982221f9b61fb1c4b3da74b4beab79/LICENSE) |
| Night Owl | `cc291eba7976b20d7c66bde6883c27b902196b07` | [MIT](https://github.com/sdras/night-owl-vscode-theme/blob/cc291eba7976b20d7c66bde6883c27b902196b07/LICENSE.md) |
| Winter is Coming | `260547834cb6ac37dd5b8bb5842cc1c8d3164946` | [MIT](https://github.com/johnpapa/vscode-winteriscoming/blob/260547834cb6ac37dd5b8bb5842cc1c8d3164946/LICENSE.md) |
| Palenight Theme | `6291efaace90855abe3d79025327ca41b9a3138c` | [MIT](https://github.com/whizkydee/vscode-palenight-theme/blob/6291efaace90855abe3d79025327ca41b9a3138c/license.md) |
| SynthWave '84 | `ecfa2fe1279f7233663fa3f98a96e6756000567b` | [MIT](https://github.com/robb0wen/synthwave-vscode/blob/ecfa2fe1279f7233663fa3f98a96e6756000567b/LICENSE) |
| Shades of Purple | `e8eb49f33e5db05ceba6677367b33ddb27ad821c` | [MIT text with an additional “With condition” section](https://github.com/ahmadawais/shades-of-purple-vscode/blob/e8eb49f33e5db05ceba6677367b33ddb27ad821c/LICENSE.md); Arbor is MIT-licensed, satisfying the stated condition |
| Cobalt2 | `c4e9574372b85afad1682ed0fdd1ac0411c62512` | [MIT](https://github.com/wesbos/cobalt2-vscode/blob/c4e9574372b85afad1682ed0fdd1ac0411c62512/LICENSE) |
| Andromeda | `d1abb48c69493000aa0133a32d594eb25e523d4f` | [MIT](https://github.com/EliverLara/Andromeda/blob/d1abb48c69493000aa0133a32d594eb25e523d4f/LICENSE.md) |

The palette values are adapted under the corresponding upstream license. The
linked license pages contain each project's copyright and permission notice and
are pinned to the same revision as the adapted source.

Copyright notices retained from those pinned upstream licenses:

- Copyright (c) 2015 - present Microsoft Corporation
- Copyright (c) 2021 Catppuccin
- Copyright (c) 2018-present Enkia
- Copyright (c) 2016 Dracula Theme
- Copyright (c) 2020 Primer
- Copyright (c) 2016 Ike Kurghinyan
- Copyright © 2017 JD
- Copyright (c) 2021 Rosé Pine
- Copyright (c) 2016-present Sven Greb <development@svengreb.de> (https://www.svengreb.de)
- Copyright (c) 2013-2022 Binaryify
- Copyright (c) 2015 Mahmoud Ali
- Copyright (c) 2018 Sarah Drasner
- Copyright (c) 2015-2017 JohnPapa.net, LLC
- Copyright (c) 2017-present Olaolu Olawuyi
- Copyright (c) 2019 Robb Owen
- Copyright (c) 2015-∞ Ahmad Awais
- Copyright (c) 2018 Wes Bos, Roberto Achar
- Copyright (c) 2017 <eliverlara@gmail.com>

The common MIT permission notice for the adaptations above follows:

> Permission is hereby granted, free of charge, to any person obtaining a copy
> of this software and associated documentation files (the “Software”), to deal
> in the Software without restriction, including without limitation the rights
> to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
> copies of the Software, and to permit persons to whom the Software is
> furnished to do so, subject to the following conditions:
>
> The above copyright notice and this permission notice shall be included in
> all copies or substantial portions of the Software.
>
> THE SOFTWARE IS PROVIDED “AS IS”, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
> IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
> FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
> AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
> LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
> OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
> SOFTWARE.

The pinned Shades of Purple license additionally says that anything built with
it should also be MIT licensed. Arbor is distributed under MIT terms.

## mermaid-rs-renderer

MIT License

Copyright (c) 2026 mermaid-rs-renderer contributors

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

## transcribe.cpp

transcribe.cpp 0.6.0, built into Arbor through `transcribe-cpp-sys` for dictation.

MIT License

Copyright (c) 2026 The transcribe.cpp authors

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

## ggml

ggml, vendored by transcribe.cpp 0.6.0.

MIT License

Copyright (c) 2023-2026 The ggml authors

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

## LobeHub icons

NVIDIA's and Cohere's marks in Settings → Voice, from `@lobehub/icons-static-svg` 1.102.0.

MIT License

Copyright (c) 2023 LobeHub

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

## Optional desktop dictation

Parakeet Ultra model weights are by Moondream (post-trained from NVIDIA Parakeet TDT 0.6B v3) under CC BY 4.0. The optional download is handy-computer's Q8_0 GGUF conversion, pinned to revision `a1539be1b849ea7463b88343e5277b373d0c4ea9`, with SHA-256 verification. Original: https://huggingface.co/moondream/parakeet-ultra. Conversion: https://huggingface.co/handy-computer/parakeet-ultra-gguf. License: https://creativecommons.org/licenses/by/4.0/.

Cohere Transcribe 2.0 and Cohere Transcribe 2.0 Nano model weights are by Cohere under the Apache License 2.0. The optional downloads are handy-computer's Q6_K GGUF conversions, pinned to revisions `c5ee570b152bafdede71a08da15a10526d889209` and `e964315c3683c5c767418452ccce0819f455ac11`, with SHA-256 verification. Originals: https://huggingface.co/CohereLabs/cohere-transcribe-2.0 and https://huggingface.co/CohereLabs/cohere-transcribe-2.0-nano. Conversions: https://huggingface.co/handy-computer/cohere-transcribe-2.0-gguf and https://huggingface.co/handy-computer/cohere-transcribe-2.0-nano-gguf. License: https://www.apache.org/licenses/LICENSE-2.0. They come with a language-ID model: SpeechBrain's ECAPA-TDNN on VoxLingua107 (Apache License 2.0, https://huggingface.co/speechbrain/lang-id-voxlingua107-ecapa), in handy-computer's Q8_0 GGUF conversion pinned to revision `e59f0f3847e77723b7d58447ef9456fa0c7e9436` (https://huggingface.co/handy-computer/lang-id-voxlingua107-ecapa-gguf), with SHA-256 verification.

Settings → Voice names each model's makers with their marks (referential use; the marks are their owners' trademarks): NVIDIA's and Cohere's from LobeHub's icon set (`@lobehub/icons-static-svg` 1.102.0, MIT, © LobeHub, https://github.com/lobehub/lobe-icons), and Moondream's traced to vector from its official image (https://moondream.ai/images/moondream_logo_color.png). In `apps/zgx/ui/assets/icons`.

Native runtime dependencies: transcribe.cpp 0.6.0 via transcribe-cpp/transcribe-cpp-sys (MIT), with the ggml, miniz and Silero VAD code it vendors (MIT), cpal 0.17.3 (Apache-2.0), and rubato 0.16.2 (MIT). See `crates/voice/NOTICE.md` for conversion provenance, changes, runtime and supported languages. Models are not included in the application bundle.

## Lead's voice

Optional downloads (Settings → Lead and its voice), never part of the application bundle, pinned by address, size and SHA-256 in `crates/voice/voices.json`:

- **Piper** 2023.11.14-2 (MIT, © Michael Hansen, https://github.com/rhasspy/piper), run as a separate program. Its release archive holds espeak-ng (GPL-3.0-or-later, https://github.com/espeak-ng/espeak-ng, through https://github.com/rhasspy/espeak-ng), piper-phonemize (MIT, https://github.com/rhasspy/piper-phonemize) and ONNX Runtime (MIT, © Microsoft Corporation).

The voices, each a download of its own, come from https://huggingface.co/rhasspy/piper-voices at commit `97f2183611472245675bc257b5849a85ad0e853e`:

- **Pierre and Jessica**: `fr_FR-upmc-medium`, UPMC, MaryTTS · Hi-Fi TTS, NVIDIA, CC BY-SA 4.0 (https://creativecommons.org/licenses/by-sa/4.0/). Recordings: https://github.com/marytts/upmc-pierre-data, https://github.com/marytts/upmc-jessica-data.
- **Siwis**: `fr_FR-siwis-medium`, SIWIS, University of Edinburgh · Hi-Fi TTS, NVIDIA, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Recordings: https://datashare.is.ed.ac.uk/handle/10283/2353.
- **John**: `en_US-john-medium`, Bryce Beattie, LibriVox, public domain. Recordings: https://librivox.org.
- **Joe**: `en_US-joe-medium`, Open Home Foundation, CC0 (https://creativecommons.org/publicdomain/zero/1.0/). Recordings: https://github.com/OHF-Voice/voice-datasets.
- **Norman**: `en_US-norman-medium`, Bryce Beattie, LibriVox, public domain. Recordings: https://librivox.org.
- **Bryce**: `en_US-bryce-medium`, Bryce Beattie, public domain.
- **Kristin**: `en_US-kristin-medium`, Bryce Beattie, LibriVox, public domain. Recordings: https://librivox.org.
- **Cori**: `en_GB-cori-medium`, Cori Samuel, LibriVox · Hi-Fi TTS, NVIDIA, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Recordings: https://www.openslr.org/109/.
- **Alba**: `en_GB-alba-medium`, CSTR, University of Edinburgh · Hi-Fi TTS, NVIDIA, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Recordings: https://datashare.ed.ac.uk/handle/10283/3270.

“Hi-Fi TTS, NVIDIA” is the base several were trained from: Bakhturina et al., *Hi-Fi Multi-Speaker English TTS Dataset*, 2021, CC BY 4.0, https://www.openslr.org/109/. Arbor removes from each voice's settings file the sounds written with two signs, which this Piper can't read; the voices themselves are unchanged. `crates/voice/samples` holds Lead's greeting said once by each voice, made with it and shared under the same terms; these ship with the app.

## The open call with Lead

- **sonora** 0.3.0 (BSD-3-Clause, https://github.com/dignifiedquire/sonora), a Rust port of WebRTC's audio processing: takes Lead's own voice out of what the microphone hears.
- **earshot** 2.0.0 (MIT OR Apache-2.0, by Carson M, https://github.com/pykeio/earshot), used under the MIT License, with the weights it embeds: tells a voice from other sounds.
- **realfft** 3 (MIT, by HEnquist, https://github.com/HEnquist/realfft): finds how late the echo comes.

sonora's licence:

```text
Copyright (c) 2011, The WebRTC Project Authors. All rights reserved.
Copyright (c) 2016, Arun Raghavan and contributors. All rights reserved.
Copyright (c) 2026, dignifiedquire. All rights reserved.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are
met:

  * Redistributions of source code must retain the above copyright
    notice, this list of conditions and the following disclaimer.

  * Redistributions in binary form must reproduce the above copyright
    notice, this list of conditions and the following disclaimer in
    the documentation and/or other materials provided with the
    distribution.

  * Neither the name of Google nor the names of its contributors may
    be used to endorse or promote products derived from this software
    without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
"AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR
A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT
HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL,
SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT
LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE,
DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY
THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
(INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
```

## Desktop app (`apps/zgx`)

The zgx interface bundles the following. Arbor's own source code there is
licensed under `LICENSE`, like the rest of the repository.

**Fonts.** Each font's licence is retained beside it in `apps/zgx/fonts/`.

| Font | License | Source | Licence file |
| --- | --- | --- | --- |
| Geist and Geist Mono | OFL-1.1 | https://github.com/vercel/geist-font | `Geist-OFL.txt` |
| Figtree | OFL-1.1 | https://github.com/erikdkennedy/figtree | `Figtree-OFL.txt` |

**Solar icons.** Most interface glyphs, in `apps/zgx/ui/assets/icons/ui/`
(also carried as code in `apps/zgx/ui/ds/icon_svgs.luau`) and in
`crates/ui/src/icons.rs`, are from the Solar Icons set (Linear weight) by
480 Design, https://github.com/480-Design/Solar-Icon-Set, licensed under the
Creative Commons Attribution 4.0 International License
(https://creativecommons.org/licenses/by/4.0/). Some are adapted (resized,
mirrored or recoloured), and a few are drawn by Arbor in the same style.
"Solar Icons by 480 Design."

**File icons.** `apps/zgx/ui/assets/icons/files/` is a copy of the Symbols set
listed above (MIT), with lightened variants for dark appearances; its licence
is retained there as `LICENSE.symbols`.

**Emoji data.** `apps/zgx/ui/ds/emoji_data.luau` is generated by
`apps/zgx/tools/emoji_data.py` from Unicode's `emoji-test.txt` (Emoji 15.1,
https://unicode.org/Public/emoji/) and CLDR's English and Chinese annotations
(https://github.com/unicode-org/cldr-json). Both are covered by the Unicode
License v3:

> UNICODE LICENSE V3
>
> COPYRIGHT AND PERMISSION NOTICE
>
> Copyright © 1991-2023 Unicode, Inc.
>
> NOTICE TO USER: Carefully read the following legal agreement. BY
> DOWNLOADING, INSTALLING, COPYING OR OTHERWISE USING DATA FILES, AND/OR
> SOFTWARE, YOU UNEQUIVOCALLY ACCEPT, AND AGREE TO BE BOUND BY, ALL OF THE
> TERMS AND CONDITIONS OF THIS AGREEMENT. IF YOU DO NOT AGREE, DO NOT
> DOWNLOAD, INSTALL, COPY, DISTRIBUTE OR USE THE DATA FILES OR SOFTWARE.
>
> Permission is hereby granted, free of charge, to any person obtaining a
> copy of data files and any associated documentation (the "Data Files") or
> software and any associated documentation (the "Software") to deal in the
> Data Files or Software without restriction, including without limitation
> the rights to use, copy, modify, merge, publish, distribute, and/or sell
> copies of the Data Files or Software, and to permit persons to whom the
> Data Files or Software are furnished to do so, provided that either (a)
> this copyright and permission notice appear with all copies of the Data
> Files or Software, or (b) this copyright and permission notice appear in
> associated Documentation.
>
> THE DATA FILES AND SOFTWARE ARE PROVIDED "AS IS", WITHOUT WARRANTY OF ANY
> KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
> MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT OF
> THIRD PARTY RIGHTS.
>
> IN NO EVENT SHALL THE COPYRIGHT HOLDER OR HOLDERS INCLUDED IN THIS NOTICE
> BE LIABLE FOR ANY CLAIM, OR ANY SPECIAL INDIRECT OR CONSEQUENTIAL DAMAGES,
> OR ANY DAMAGES WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS,
> WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION,
> ARISING OUT OF OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THE DATA
> FILES OR SOFTWARE.
>
> Except as contained in this notice, the name of a copyright holder shall
> not be used in advertising or otherwise to promote the sale, use or other
> dealings in these Data Files or Software without prior written
> authorization of the copyright holder.

**Git logo.** The Git plugin's icon (`apps/zgx/plugins-builtin/git/icon.svg`)
is the Git logo by Jason Long, licensed under the Creative Commons Attribution
3.0 Unported License (https://creativecommons.org/licenses/by/3.0/); see
https://git-scm.com/downloads/logos.

**Theme templates.** zgx's built-in theme templates
(`apps/zgx/src/plugins/theme_templates.rs`) are the palette adaptations listed
under "Bundled theme palette adaptations" above, written out as templates for
the families that have both a light and a dark variant: Visual Studio Code
Dark+/Light+, Catppuccin, Tokyo Night, GitHub, Ayu, Gruvbox, Rosé Pine, Night
Owl and Winter is Coming. Each is MIT licensed; the copyright notices and the
MIT permission notice above apply to them, and each template's `theme.luau`
names its upstream project, revision and licence.

**Agent and service logos.** The agent, model-provider, registry and service
marks in `apps/zgx/ui/assets/icons/` (including `registry/`) and any logos
fetched from the ACP registry are trademarks of their respective owners. They
are used only to identify the corresponding products, and their use does not
imply affiliation with or endorsement by those owners.

**Original artwork.** The gallery's plates
(`apps/zgx/ui/assets/art/plate-*.jpg`) are original Arbor artwork, not
third-party material.
