# Changelog

## [3.0.0](https://github.com/RedsXDD/neopywal.nvim/compare/v2.6.0...v3.0.0) (2026-12-25)


### ⚠ BREAKING CHANGES

* lazy load Neopywal modules
* **config:** Overwriting highlight groups across both colorscheme styles now has to be done inside the "all" table, e.g.:
* **config:** Overwriting colors across both colorscheme styles now has to be done inside the "all" table, e.g.:
* **palette:** The "use_wallust" and "colorscheme_file" options have been removed in favour of the "use_palette" option.
* **config:** remove "styles.lsp" backwards compatability

### Features

* add Hellwal palette support ([5815215](https://github.com/RedsXDD/neopywal.nvim/commit/5815215f1e3dab39ea6b151a8cc0212c908c291c)), closes [#45](https://github.com/RedsXDD/neopywal.nvim/issues/45)
* add Matugen palette support ([93f01db](https://github.com/RedsXDD/neopywal.nvim/commit/93f01dbb98efd2522b671d1168fc1161027959e6)), closes [#30](https://github.com/RedsXDD/neopywal.nvim/issues/30)
* **config:** add "dark/light" options to "custom_colors" ([9d496c9](https://github.com/RedsXDD/neopywal.nvim/commit/9d496c98511520aec1433683d3c4c604d5a94d28))
* **config:** add "dark/light" options to "custom_highlights" ([1534b19](https://github.com/RedsXDD/neopywal.nvim/commit/1534b19c6b19d40989e9864e8647f0a438f26786))
* **editor:** improve diff syntax colors ([7e531e7](https://github.com/RedsXDD/neopywal.nvim/commit/7e531e71dc744874f331b23bed4a9458cda6c294))
* **editor:** improve Pmenu background color ([5f1b09b](https://github.com/RedsXDD/neopywal.nvim/commit/5f1b09ba761df6cc9a0a2d5380fdee0ae2206dfc))
* **editor:** improve TabLineSel highlight ([9b4e013](https://github.com/RedsXDD/neopywal.nvim/commit/9b4e01395fc88385f48fc1f1b4079a72077fc4e4))
* **get_colors:** make extra_colors param behaves as custom_colors ([9bd8c83](https://github.com/RedsXDD/neopywal.nvim/commit/9bd8c83ff78219dae43242625cefc7e440faf7c4))
* improve neopywal-light colors ([b75cf4a](https://github.com/RedsXDD/neopywal.nvim/commit/b75cf4a0ed6bbcff66cb8092c6c4f0254faaf364))
* improve styles of dashboard plugins ([eb31878](https://github.com/RedsXDD/neopywal.nvim/commit/eb318782d782ee1357095766972a5b153a28793e))
* **interactive:** add interactive mode ([fa13d2a](https://github.com/RedsXDD/neopywal.nvim/commit/fa13d2a4a9e9b44049145a28775ccf4f02815807))
* **lsp:** improve LspReference highlights ([accafa2](https://github.com/RedsXDD/neopywal.nvim/commit/accafa2a3ee1da5f71f1895abedd68131fa82e39))
* **mini.icons:** improve fallback icon color ([9331a1c](https://github.com/RedsXDD/neopywal.nvim/commit/9331a1cf72ffd33ee285f05b07922d8a164947f7))
* **mini.trailspace:** allow configuring bg and fg colors ([892b338](https://github.com/RedsXDD/neopywal.nvim/commit/892b3383ef624f79b042652b9fdd719c2fbe90a3))
* **notify:** add option to control notifications ([c7e137a](https://github.com/RedsXDD/neopywal.nvim/commit/c7e137ac079f05c501f53f72eb79880697fafd58)), closes [#40](https://github.com/RedsXDD/neopywal.nvim/issues/40)
* **palette:** add "dark/light" palette options ([df179ff](https://github.com/RedsXDD/neopywal.nvim/commit/df179ff0697301164ec21215d9ab14e20bac18e9))
* **plugins:** add blink.cmp ([4534676](https://github.com/RedsXDD/neopywal.nvim/commit/453467601ecd6668797363f5fd6be333accf3c4f))
* **plugins:** add mini.snippets ([615e8c7](https://github.com/RedsXDD/neopywal.nvim/commit/615e8c7946cabde4eafe4f1fb3de508fedac8f18))
* **plugins:** add nvim-navbuddy ([61653ec](https://github.com/RedsXDD/neopywal.nvim/commit/61653ecd33fe4f08b370fcacec49a5eee9bd3910))
* **plugins:** add snacks.nvim ([26cceac](https://github.com/RedsXDD/neopywal.nvim/commit/26cceac0810f902b33c4fc63b32d164390ddb1c9))
* **plugins:** add todo-comment.nvim ([a1a695f](https://github.com/RedsXDD/neopywal.nvim/commit/a1a695fc7c476cfbe08fc4c57c40f35ff8f0fff6))
* **plugins:** improve bg of "leap" plugins ([a07b63a](https://github.com/RedsXDD/neopywal.nvim/commit/a07b63a4ba80a76ba147bcab95f3e62c808efca8))
* **snacks:** add nvchad style ([943846c](https://github.com/RedsXDD/neopywal.nvim/commit/943846c2cb21d662b1986c7fdcb00535d4be34ff))
* **treesitter:** improve type highlights ([c40f105](https://github.com/RedsXDD/neopywal.nvim/commit/c40f105bc55e27b3a7ebc9ea8ba862cbbfc3eff4))
* **utils/color:** add desaturation functionality ([50046f7](https://github.com/RedsXDD/neopywal.nvim/commit/50046f7a8ba9beb59e5769bfbee4c908d2f67aa6))
* **utils/color:** support hsl color space ([7b5b6b1](https://github.com/RedsXDD/neopywal.nvim/commit/7b5b6b112aec7c2c7efbe74cadf0424680ab0133))


### Bug Fixes

* **compiler:** improper theme switch on recompile ([9792313](https://github.com/RedsXDD/neopywal.nvim/commit/97923134666e142ac4a3988160a505453cb25e89))
* **config:** improper path_sep for neopywal cache folder ([01fde26](https://github.com/RedsXDD/neopywal.nvim/commit/01fde26f84adc94537d0fd3c36f65731a1d45009))
* **config:** properly recompile if neovide is detected ([543bd93](https://github.com/RedsXDD/neopywal.nvim/commit/543bd93d2dd91a50f4f2065cac30239c369d5141))
* **editor:** eob characters being mistakenly visible ([b42301e](https://github.com/RedsXDD/neopywal.nvim/commit/b42301e4203f0416a82312593eead03f07b6505a))
* **lib/palette:** typo in "specialchar" ([39bae9e](https://github.com/RedsXDD/neopywal.nvim/commit/39bae9ea2f4022ebb7e495e08feaed5a4b1c843b))
* **lualine:** improper inactive bg colors ([e77e1f2](https://github.com/RedsXDD/neopywal.nvim/commit/e77e1f21be0f7116da45f5b164a15e6f7b0f39d7))
* **mapper:** support non-existent modules ([a66a612](https://github.com/RedsXDD/neopywal.nvim/commit/a66a6120e937fcd89e0e4370c0e6f2dd2ff5968f))
* **mini.files:** wrong bg color for buffer titles ([b14a6b0](https://github.com/RedsXDD/neopywal.nvim/commit/b14a6b0ebfd198d5addf1da7947ca5d6b15670b4))
* **palette:** invalid path sep on windows ([928d112](https://github.com/RedsXDD/neopywal.nvim/commit/928d112194d26210545da735e73fee68568e2d79))
* **palette:** properly parse use_palette styles ([9ea7773](https://github.com/RedsXDD/neopywal.nvim/commit/9ea777329d5f0d4bb7c770ecc8fe44f0a11f241d))
* **palette:** transparent background on kitty term ([86205cf](https://github.com/RedsXDD/neopywal.nvim/commit/86205cf16c5b09507f174e088e56a76d74a1af41))
* **plugins/treesitter:** improper [@keyword](https://github.com/keyword).function hl link ([d4c9782](https://github.com/RedsXDD/neopywal.nvim/commit/d4c978215e3aa7b2d171d7a1a968b223713019d0))
* **reloader:** double recompile notification ([3d953c3](https://github.com/RedsXDD/neopywal.nvim/commit/3d953c387d59ed42f5e5fc5b75870f9696f585d7))
* **reloader:** reload dark and light theme variants separately ([5fd3e5c](https://github.com/RedsXDD/neopywal.nvim/commit/5fd3e5c369a332abe8d232490ff1358b5a6dde55))
* **snacks:** improper SnacksDashboardTerminal config ([ef1673b](https://github.com/RedsXDD/neopywal.nvim/commit/ef1673b70c1e569084378ed2ba0bf028a5c4197a))
* **treesitter/lsp:** commented out #if/#elif on C code blocks ([9249a03](https://github.com/RedsXDD/neopywal.nvim/commit/9249a0319fd290ff9c6e9652efdb6c4eb2c6073b))
* **which-key:** properly handle bg transparency ([70480e0](https://github.com/RedsXDD/neopywal.nvim/commit/70480e091b97ecccc65ad900d4eb5b783c0fd872))
* **windows:** update default colorscheme path ([95425ee](https://github.com/RedsXDD/neopywal.nvim/commit/95425eea6411eebc17c2fcdc46d1c45e57d99205)), closes [#41](https://github.com/RedsXDD/neopywal.nvim/issues/41) [#42](https://github.com/RedsXDD/neopywal.nvim/issues/42)


### Performance Improvements

* **config:** fetch modification time of palette ([77623df](https://github.com/RedsXDD/neopywal.nvim/commit/77623df1c3f9eb7b14c009b6f12ef67152406228))
* **init:** lazy load reloader and commands ([eedbb5c](https://github.com/RedsXDD/neopywal.nvim/commit/eedbb5c79569b23b9d39c05cbacb26715e9158ac))
* lazy load Neopywal modules ([dae81ce](https://github.com/RedsXDD/neopywal.nvim/commit/dae81cef9b89677c33a4a88217434003e6c1dd7c))
* **palettes:** convert palettes into .lua ([669eaae](https://github.com/RedsXDD/neopywal.nvim/commit/669eaae0e2aac566a023c01e3718d7a3866ae01a))


### Code Refactoring

* **config:** remove "styles.lsp" backwards compatability ([c5abf50](https://github.com/RedsXDD/neopywal.nvim/commit/c5abf50d8af65814119d67a1b108e7b84215ba9e))

## [2.6.0](https://github.com/RedsXDD/neopywal.nvim/compare/v2.5.0...v2.6.0) (2024-08-09)


### Features

* **editor:** improve Diff highlights ([0c3f219](https://github.com/RedsXDD/neopywal.nvim/commit/0c3f2192837db0500601a8c5ef800e7a7fd7bea0))
* **kinds:** add "Macro" and "Type" kinds ([e96f789](https://github.com/RedsXDD/neopywal.nvim/commit/e96f78955d90c73612e6aaf5bf7afdffcf0259b5))
* **kinds:** add ccls-specific kinds ([2a6370b](https://github.com/RedsXDD/neopywal.nvim/commit/2a6370bb1017fa7427f866badc3c9cdf0dc2884f))
* **plugins:** add diffview.nvim ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add fern.vim ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add fidget.nvim ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add fzf-lua ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add grug-far.nvim ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add headlines.nvim ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add indentmini.nvim ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add lightline.vim ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add lir.nvim ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add lspsaga.nvim ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add markdown.nvim ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add mason.nvim ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add neogit ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add neotest ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add NormalNvim ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add notifier.nvim ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add nvim-dap ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add nvim-dap-ui ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add nvim-scrollbar ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add nvim-surround ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add nvim-tree.lua ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add nvim-treesitter-context ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add nvim-ts-rainbow ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add nvim-ts-rainbow2 ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add nvim-ufo ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add nvim-window-picker ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add octo.nvim ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add overseer.nvim ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add pounce.nvim ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add rainbow-delimiters.nvim ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add reactive.nvim ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add trouble.nvim ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add vim-airline ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add vim-clap ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add vim-dadbod-ui ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add vim-glyph-palette ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add vimwiki ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** add yanky.nvim ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **plugins:** additional plugin support ([c2db621](https://github.com/RedsXDD/neopywal.nvim/commit/c2db621ef3e4c0391f48fdefa0b14950cb077f24))
* **utils:** consistent rainbow colors ([3eb1e61](https://github.com/RedsXDD/neopywal.nvim/commit/3eb1e61c66044f4452b31977210d5ef5a169c403))


### Bug Fixes

* **editor:** dark window seperator with transparent background ([aa5ce21](https://github.com/RedsXDD/neopywal.nvim/commit/aa5ce21cb9b474bfd90cf5163ba4e75d78d8e966))
* **reloader:** prevent reloading on other colorschemes ([511b110](https://github.com/RedsXDD/neopywal.nvim/commit/511b110999d85e46982774457639280f704ed704))
* **utils,hex:** fix undefined "C" variable ([df0d54a](https://github.com/RedsXDD/neopywal.nvim/commit/df0d54a79633e30b0647d388d3951516375e288f))

## [2.5.0](https://github.com/RedsXDD/neopywal.nvim/compare/v2.4.0...v2.5.0) (2024-07-31)


### Features

* live reload when pywal theme changes ([dc5cad2](https://github.com/RedsXDD/neopywal.nvim/commit/dc5cad28c2ba53ebdb6dd5d4fc4a855cf8868168)), closes [#25](https://github.com/RedsXDD/neopywal.nvim/issues/25)
* **plugins:** add barbar.nvim ([cc8df70](https://github.com/RedsXDD/neopywal.nvim/commit/cc8df701e85e4183ecf67fbb036489d347def5d3))
* **plugins:** add dropbar.nvim ([57476bc](https://github.com/RedsXDD/neopywal.nvim/commit/57476bc81b59d9e48cef30e8263166987584fa28))
* **plugins:** add hop.nvim ([37fdbf5](https://github.com/RedsXDD/neopywal.nvim/commit/37fdbf57be66a8557cccc389a295e14a743884d3))
* **plugins:** add leap.nvim ([9e3dae1](https://github.com/RedsXDD/neopywal.nvim/commit/9e3dae1e8eebd1ec4c2494003f31c5813fca091f))
* **plugins:** add telekasten.nvim ([1d4c8cb](https://github.com/RedsXDD/neopywal.nvim/commit/1d4c8cb96be865af614e74f37893ba45b3dfe68b))
* **plugins:** add vim-illuminate ([d167b77](https://github.com/RedsXDD/neopywal.nvim/commit/d167b7719f13bd9d56aba0e394920aa22d4c7765))
* **plugins:** add vim-sandwich ([f0438ba](https://github.com/RedsXDD/neopywal.nvim/commit/f0438ba7b01417cd5639cd7a7a4c70e2c5cd23c9))
* **plugins:** add vim-sneak ([25dddc5](https://github.com/RedsXDD/neopywal.nvim/commit/25dddc5061d8717138f78f7299dddba5de4dbe37))


### Bug Fixes

* improper live config reloading ([28feac3](https://github.com/RedsXDD/neopywal.nvim/commit/28feac3c50e1f7d3134f34162d88b5572372df26))
* **palette:** default "colorscheme_file" overwritting "use_wallust" ([9519132](https://github.com/RedsXDD/neopywal.nvim/commit/95191323489490cf135b4b1a9f9131fa50e45114))
* **palette:** improper evaluation for "use_palette" option ([24b79ea](https://github.com/RedsXDD/neopywal.nvim/commit/24b79ea8f0465934f7ba62d88484bc6759c0a030))


### Reverts

* "docs(readme,plugins): put "mini.nvim" in alphabetical order" ([8cf93f2](https://github.com/RedsXDD/neopywal.nvim/commit/8cf93f284ea1cd0d942ec4dd658bda079a61c4ab))
* "perf(load): split setup and cache generation" ([38f2a74](https://github.com/RedsXDD/neopywal.nvim/commit/38f2a74c66410f46fe68af58d9d63e0ba62cb208))
* "refactor(cache): add cache module" ([279a491](https://github.com/RedsXDD/neopywal.nvim/commit/279a491585b86332bd4bf6c1b95d9def0bb7a218))

## [2.4.0](https://github.com/RedsXDD/neopywal.nvim/compare/v2.3.0...v2.4.0) (2024-07-25)


### Features

* **bufferline:** improve tabline colors ([e1ac55b](https://github.com/RedsXDD/neopywal.nvim/commit/e1ac55b0dfa633d738dba81c6bb65f0854770ec5))
* consistent item kinds highlights ([159e886](https://github.com/RedsXDD/neopywal.nvim/commit/159e886ef875c50e971fb33a0e2635a0f4493c80))
* **editor:** improve tabline colors ([e1ac55b](https://github.com/RedsXDD/neopywal.nvim/commit/e1ac55b0dfa633d738dba81c6bb65f0854770ec5))
* **plugins:** accept functions for "color" options ([5def8ac](https://github.com/RedsXDD/neopywal.nvim/commit/5def8ac41844f489808b313d196e1546a9fb2785))
* **plugins:** add aerial.nvim ([4943f7d](https://github.com/RedsXDD/neopywal.nvim/commit/4943f7d09379ec8a684d087db440bbbba61bfe30))
* **plugins:** add ALE ([f54f442](https://github.com/RedsXDD/neopywal.nvim/commit/f54f442d6f48bd5554d2fc6b3fe72ca45ac3a9f5))
* **plugins:** add barbecue.nvim ([1e283de](https://github.com/RedsXDD/neopywal.nvim/commit/1e283de611f1c9cf17a80ef68cc91e7bfb2d4994))
* **plugins:** add beacon.nvim ([133f82c](https://github.com/RedsXDD/neopywal.nvim/commit/133f82c6b6118cb292fc2e99a63a1a90f09fc322))
* **plugins:** add harpoon ([6babc4a](https://github.com/RedsXDD/neopywal.nvim/commit/6babc4aae72a29407c5eb6fdf882f9f6c159d5d2))
* **plugins:** add nvim-navic ([c497fcf](https://github.com/RedsXDD/neopywal.nvim/commit/c497fcf004395f6dbe70ff7035fc6d1ba3140388))
* **plugins:** add symbols_outline.nvim ([bd80566](https://github.com/RedsXDD/neopywal.nvim/commit/bd8056625b4267409ba80a4a52159b1f3c953c31))

## [2.3.0](https://github.com/RedsXDD/neopywal.nvim/compare/v2.2.0...v2.3.0) (2024-07-22)


### Features

* **flash.nvim:** improve background color ([33ecfb9](https://github.com/RedsXDD/neopywal.nvim/commit/33ecfb996c06bb0449f65421929fc307384b65ce))
* **lualine:** add configuration options ([d889c1a](https://github.com/RedsXDD/neopywal.nvim/commit/d889c1aaf4da97ec36a1d6bd3ba24bf33df9359a))
* **mini.cursorword:** add styling option ([7dea89f](https://github.com/RedsXDD/neopywal.nvim/commit/7dea89f4d719f2daf987d01eb33f865cdda57571))
* **mini.hipatterns:** add styling options ([7dea89f](https://github.com/RedsXDD/neopywal.nvim/commit/7dea89f4d719f2daf987d01eb33f865cdda57571))
* **mini.nvim:** complete mini.nvim integration ([7dea89f](https://github.com/RedsXDD/neopywal.nvim/commit/7dea89f4d719f2daf987d01eb33f865cdda57571))
* **mini.statusline:** add "mode_colors" option ([df5f19c](https://github.com/RedsXDD/neopywal.nvim/commit/df5f19cf919860466b3b3164b08f8fc2d47457cd))
* **plugins:** add mini.animate ([7dea89f](https://github.com/RedsXDD/neopywal.nvim/commit/7dea89f4d719f2daf987d01eb33f865cdda57571))
* **plugins:** add mini.clue ([7dea89f](https://github.com/RedsXDD/neopywal.nvim/commit/7dea89f4d719f2daf987d01eb33f865cdda57571))
* **plugins:** add mini.completion ([7dea89f](https://github.com/RedsXDD/neopywal.nvim/commit/7dea89f4d719f2daf987d01eb33f865cdda57571))
* **plugins:** add mini.deps ([7dea89f](https://github.com/RedsXDD/neopywal.nvim/commit/7dea89f4d719f2daf987d01eb33f865cdda57571))
* **plugins:** add mini.jump ([7dea89f](https://github.com/RedsXDD/neopywal.nvim/commit/7dea89f4d719f2daf987d01eb33f865cdda57571))
* **plugins:** add mini.jump2d ([7dea89f](https://github.com/RedsXDD/neopywal.nvim/commit/7dea89f4d719f2daf987d01eb33f865cdda57571))
* **plugins:** add mini.map ([7dea89f](https://github.com/RedsXDD/neopywal.nvim/commit/7dea89f4d719f2daf987d01eb33f865cdda57571))
* **plugins:** add mini.notify ([7dea89f](https://github.com/RedsXDD/neopywal.nvim/commit/7dea89f4d719f2daf987d01eb33f865cdda57571))
* **plugins:** add mini.operators ([7dea89f](https://github.com/RedsXDD/neopywal.nvim/commit/7dea89f4d719f2daf987d01eb33f865cdda57571))
* **plugins:** add mini.surround ([7dea89f](https://github.com/RedsXDD/neopywal.nvim/commit/7dea89f4d719f2daf987d01eb33f865cdda57571))
* **plugins:** add mini.test ([7dea89f](https://github.com/RedsXDD/neopywal.nvim/commit/7dea89f4d719f2daf987d01eb33f865cdda57571))
* **plugins:** add mini.trailspace ([7dea89f](https://github.com/RedsXDD/neopywal.nvim/commit/7dea89f4d719f2daf987d01eb33f865cdda57571))
* **which_key:** improve main colors ([2fadcbe](https://github.com/RedsXDD/neopywal.nvim/commit/2fadcbe160644d47c9231315feecaa3f87044b5a))


### Bug Fixes

* **setup:** "default_" option handling ([83f18e2](https://github.com/RedsXDD/neopywal.nvim/commit/83f18e2d50270ebf07b75017218433a5031eadd0))
* **setup:** default_plugins not hadling mini.nvim ([ed1c2da](https://github.com/RedsXDD/neopywal.nvim/commit/ed1c2dae041b4b0f05a19359cdcb33cf6d9255da))
* **setup:** nil "user_config.plugins" table ([125b082](https://github.com/RedsXDD/neopywal.nvim/commit/125b082eff9280a5efe6ba5f6dafbe09305202db))


### Performance Improvements

* **load:** split setup and cache generation ([fea42ed](https://github.com/RedsXDD/neopywal.nvim/commit/fea42ed3e5ca5cdd8e7c7f83c492d5c436f34644))

## [2.2.0](https://github.com/RedsXDD/neopywal.nvim/compare/v2.1.0...v2.2.0) (2024-07-20)


### Features

* **indent_blankline:** add "colored_indent_levels" option ([f660096](https://github.com/RedsXDD/neopywal.nvim/commit/f660096a66ab1befe9dbf28db8d1cbbd5aa0f6c0))
* **indent_blankline:** add "scope_color" option ([84f6dfb](https://github.com/RedsXDD/neopywal.nvim/commit/84f6dfbe139d082eb4c7f3686812958cb3323e10))
* **mini.indentscope:** "scopePrefix" highlight ([3f0f4ed](https://github.com/RedsXDD/neopywal.nvim/commit/3f0f4ed09bd186a532c3006f8d0bf2e2b06b176a))
* **mini.indentscope:** add "scope_color" option ([0508aca](https://github.com/RedsXDD/neopywal.nvim/commit/0508aca9388748cd33ad40433291aae9542d09d0))
* **plugins:** add colorful_winsep.nvim ([9188723](https://github.com/RedsXDD/neopywal.nvim/commit/9188723d85d6b1f8e9d5d5c7dcd49db6c8978501))
* **plugins:** add flash.nvim ([3007d48](https://github.com/RedsXDD/neopywal.nvim/commit/3007d48d1ece0a7a8290c299ce451aa8fcee918b))


### Bug Fixes

* **compiler:** prioritize "load" over "loadstring" ([6471ebb](https://github.com/RedsXDD/neopywal.nvim/commit/6471ebb594f5205d3fa506b4a894e47ac73242c8))
* **indent_blankline:** invalid highlight groups ([a326a10](https://github.com/RedsXDD/neopywal.nvim/commit/a326a10ccb761415c1e25df8b61a2070b5911e18))
* **mapper:** boolean plugin option handling ([7fa0134](https://github.com/RedsXDD/neopywal.nvim/commit/7fa0134a1e84fca9f719d0f942ea968b210165d0))
* **mapper:** improper boolean to table conversion ([79ec105](https://github.com/RedsXDD/neopywal.nvim/commit/79ec10558339ef73ad03516f545adf168dd9fa74))
* **palette:** do proper "custom_colors" handling ([c5b9b88](https://github.com/RedsXDD/neopywal.nvim/commit/c5b9b882122d43d2a253b8cf341617b7128ab5f5))

## [2.1.0](https://github.com/RedsXDD/neopywal.nvim/compare/v2.0.0...v2.1.0) (2024-07-16)


### Features

* "use_palette" option ([a869aec](https://github.com/RedsXDD/neopywal.nvim/commit/a869aecf4157e0bc8d83e11d27a1155ab22599fc))
* add gitsigns plugin ([f6ee75a](https://github.com/RedsXDD/neopywal.nvim/commit/f6ee75af915c803a60a574b90710ca27870d4deb))
* add mini.diff support ([a5e0a21](https://github.com/RedsXDD/neopywal.nvim/commit/a5e0a21bccde196860b24e1d7123a3738a92c826))
* **get_colors:** accept function "custom_colors" ([16dd7b7](https://github.com/RedsXDD/neopywal.nvim/commit/16dd7b7ca6f139ebe80824bcf3f4e3177e509feb))
* **get_colors:** add C.diff_untracked variable ([f1f9458](https://github.com/RedsXDD/neopywal.nvim/commit/f1f9458ba96716bb83b86d2d47fc2011327f9e9b))
* **get_colors:** add color variables ([1e93cc8](https://github.com/RedsXDD/neopywal.nvim/commit/1e93cc864e7e411de4a973e760c21c83d1422698))


### Bug Fixes

* **get_colors:** not generating light theme ([4419d7f](https://github.com/RedsXDD/neopywal.nvim/commit/4419d7fbcc04099b04240f89cd468b5016a598a6))

## [2.0.0](https://github.com/RedsXDD/neopywal.nvim/compare/v1.2.0...v2.0.0) (2024-07-14)


### ⚠ BREAKING CHANGES

* rename "lspconfig" option to "lsp"

### Features

* add mini.icons support ([76e8a85](https://github.com/RedsXDD/neopywal.nvim/commit/76e8a8508676d21d6f8e5754c947179f3b28cb57))
* **lsp:** add styling option for inlay hints ([61ed549](https://github.com/RedsXDD/neopywal.nvim/commit/61ed5492c79976a24083822bc88885ed0e809585))
* **lsp:** add styling options ([32fdb64](https://github.com/RedsXDD/neopywal.nvim/commit/32fdb64c46e7b8c3603b278a3788d7ce18ec3233))
* **lsp:** background color for inlay hints ([ebd8311](https://github.com/RedsXDD/neopywal.nvim/commit/ebd831127832deb3bf0b80c22b90c3ab64bf78b5))
* **telescope:** better PromptCounter colors ([05b40a3](https://github.com/RedsXDD/neopywal.nvim/commit/05b40a37f8cea0f24bfcd173a797e0a1461916d7))


### Bug Fixes

* **telescope:** inaccurate background colors ([942fc6b](https://github.com/RedsXDD/neopywal.nvim/commit/942fc6b9cfb4b304160738041e950e5a081a0b24))
* **telescope:** inaccurate title colors ([ea49ab0](https://github.com/RedsXDD/neopywal.nvim/commit/ea49ab043fe607575e989ecc73227f8709ce0714))


### Code Refactoring

* rename "lspconfig" option to "lsp" ([6fe86e9](https://github.com/RedsXDD/neopywal.nvim/commit/6fe86e974f0da4716080a29463772e5f257bd28f))

## [1.2.0](https://github.com/RedsXDD/neopywal.nvim/compare/v1.1.1...v1.2.0) (2024-07-13)


### Features

* **mapper:** accept boolean and table config ([de52bfd](https://github.com/RedsXDD/neopywal.nvim/commit/de52bfd01455c91bfc2bd043fe20bed245784339))
* **mapper:** add "mapper.lua" module ([ac51c77](https://github.com/RedsXDD/neopywal.nvim/commit/ac51c7762cfde7905d4208987312fc5c4bb99559))
* **noice:** improve background for LSP status ([dcb4098](https://github.com/RedsXDD/neopywal.nvim/commit/dcb409821aa828358e4c963b566659bfd374682e))
* **plugins/feline:** proper feline.nvim support ([8b60526](https://github.com/RedsXDD/neopywal.nvim/commit/8b605260297a100e7f611538fc614a178846b67f))
* **telescope:** add nvchad style ([2c52ac5](https://github.com/RedsXDD/neopywal.nvim/commit/2c52ac51f5ca04c3c46ac0ab2ca87332469c8aeb))


### Bug Fixes

* **feline:** improper gitsigns handling ([0b0b7e4](https://github.com/RedsXDD/neopywal.nvim/commit/0b0b7e48e21716b3aebaa4bc46cef2b6195aa8f2))
* **feline:** proper git branch spacing ([bc44124](https://github.com/RedsXDD/neopywal.nvim/commit/bc4412455710adce831d937a7562b6cfbf1460fc))

## [1.1.1](https://github.com/RedsXDD/neopywal.nvim/compare/v1.1.0...v1.1.1) (2024-07-08)


### Bug Fixes

* "M.load()" not respecting "vim.o.background" ([0754ff3](https://github.com/RedsXDD/neopywal.nvim/commit/0754ff354046b10b8d7a93c8951215b8b840f621))
* get_colors cache_dir on windows ([2f76022](https://github.com/RedsXDD/neopywal.nvim/commit/2f76022b5256a53f700225384ed1b2c1e5ae1e18))

## [1.1.0](https://github.com/RedsXDD/neopywal.nvim/compare/v1.0.0...v1.1.0) (2024-07-06)


### Features

* "vim.o.background" support ([2b7b296](https://github.com/RedsXDD/neopywal.nvim/commit/2b7b296d01544c9cecf2b497172c1a6d04b8d831))
* improve notifications ([e31ca4a](https://github.com/RedsXDD/neopywal.nvim/commit/e31ca4a2c0c70412a4738fc9df2963f907eef3eb))


### Bug Fixes

* **compiler:** malformed string formatting ([f8d3bbb](https://github.com/RedsXDD/neopywal.nvim/commit/f8d3bbb4416be079cc31a1210b483d3eb72bf8eb))
* running concurrent M.load() calls ([e78a4f3](https://github.com/RedsXDD/neopywal.nvim/commit/e78a4f30ba2675934d6fcff4e66ba602b1d8b9e7))


### Reverts

* "refactor: local default_options table" ([f6ab6b0](https://github.com/RedsXDD/neopywal.nvim/commit/f6ab6b0353da241f0dc1d6d02138b003f88e0d63))

## 1.0.0 (2024-07-04)


### ⚠ BREAKING CHANGES

* since all the files having been moved, many "require" function calls have to be updated.
* **plugins:** drop ALE support
* **get_colors:** remove "transparent" key
* colorscheme compiler
* **init.lua:** Renamed `terminal` option to `terminal_colors`.
* **init.lua:** Renamed `transparent` option to `transparent_background`.
* **bufferline.lua:** Added setup function for ease of custom user configuration.
* **bufferline.lua:** Improved bufferline theming.

### Features

* `colorscheme_file` option ([f374f5d](https://github.com/RedsXDD/neopywal.nvim/commit/f374f5d25e4bc9ecd457f01d31557de61246e02d))
* `show_split_lines` option ([41a22b3](https://github.com/RedsXDD/neopywal.nvim/commit/41a22b3a0dff9b7101833b020044c13ad0964335))
* Added `show_end_of_buffer` option. ([a253784](https://github.com/RedsXDD/neopywal.nvim/commit/a2537846841be684e8f3a57843e5cbd1fb355bfd))
* Added additional styling options. ([e9a518a](https://github.com/RedsXDD/neopywal.nvim/commit/e9a518a71ab98dc96718c85c48458d2efb295ca4))
* added background dim option. ([aada680](https://github.com/RedsXDD/neopywal.nvim/commit/aada68043bc417886015f1b10247c8c9309770e2))
* added CmpItemKind highlight groups. ([b96b5c5](https://github.com/RedsXDD/neopywal.nvim/commit/b96b5c52297ac34649f8b2263814075293b9d7c9))
* Added colorizer.lua ([65bed53](https://github.com/RedsXDD/neopywal.nvim/commit/65bed53ab3b4324c1657cbb00f97a98e94928d4c))
* Added custom_highlights setting. ([42a517c](https://github.com/RedsXDD/neopywal.nvim/commit/42a517c8ffa6ef822b20acf8a2201dab13b61d2f))
* Added extra nvim-notify plugin options/highlights. ([3fd0acf](https://github.com/RedsXDD/neopywal.nvim/commit/3fd0acf86a6349a77aed84257f1fdd74e65530b2))
* Added lazygit support. ([5427628](https://github.com/RedsXDD/neopywal.nvim/commit/5427628888c137a92a8b2d51f82d525507882a53))
* Added Noice.nvim plugin integration. ([74b7324](https://github.com/RedsXDD/neopywal.nvim/commit/74b73244c00a88661dd9b3ead1b211056fe2e6bd))
* Added Ok diagnostic highlights. ([a43730b](https://github.com/RedsXDD/neopywal.nvim/commit/a43730bd13a2f89ee1bd1ba2cc65c625f70fc3b9))
* Added support for custom user color variables. ([e7fbb66](https://github.com/RedsXDD/neopywal.nvim/commit/e7fbb66683ab027bb39c04ffe43b240e38efe14d))
* added support for user color customization. ([604686f](https://github.com/RedsXDD/neopywal.nvim/commit/604686ff5ec56c9584574d116b4023d6d266a49e))
* added terminal highlights. ([0da7454](https://github.com/RedsXDD/neopywal.nvim/commit/0da74545973c882d65d7f89e2c6bd5050b127c08))
* Added terminal option for applying terminal colorscheme. ([98f9a76](https://github.com/RedsXDD/neopywal.nvim/commit/98f9a76143dadc28e0d7ea1086df1782736c5a5a))
* added transparent background support. ([b7b795e](https://github.com/RedsXDD/neopywal.nvim/commit/b7b795e4c55ef50d85a3699011b85723539e74b3))
* added wallust support. ([e6d578c](https://github.com/RedsXDD/neopywal.nvim/commit/e6d578ccc6b5a6ebaa5ba47ddf7a4ca7af1c0930))
* **bufferline:** add `indicator` highlights ([063ef45](https://github.com/RedsXDD/neopywal.nvim/commit/063ef453bbb4bfc9d0bf50901b04d722c7882146))
* **bufferline:** improve `trunc_marker` bg ([031b6ac](https://github.com/RedsXDD/neopywal.nvim/commit/031b6ac2903c91351383d36926fbb5990febfa95))
* colorscheme compiler ([0c4a6c4](https://github.com/RedsXDD/neopywal.nvim/commit/0c4a6c44e942502bd27230f40bd0576fb2b16dd8))
* **editor:** improve "String" ([cb9d234](https://github.com/RedsXDD/neopywal.nvim/commit/cb9d234a6306b71b4c56c52c21b89c8543a87656))
* **editor:** improve diff highlights ([921c3b2](https://github.com/RedsXDD/neopywal.nvim/commit/921c3b2fc3ac5b3016d1362de9cd3190878381a2))
* **plugins:** improve ALE highlights ([3a71c8b](https://github.com/RedsXDD/neopywal.nvim/commit/3a71c8ba9e62dc3c25c39f63bc14e0e49236d4a3))
* **plugins:** improve Coc highlights ([18b6c01](https://github.com/RedsXDD/neopywal.nvim/commit/18b6c01092a240e2e0776279aaabd264ae3fef98))
* **plugins:** improve dashboard-nvim highlights ([728219b](https://github.com/RedsXDD/neopywal.nvim/commit/728219b3a43f3955c745ed11a50543ac79e506da))
* **plugins:** improve lsp highlights ([99c5e07](https://github.com/RedsXDD/neopywal.nvim/commit/99c5e0766117893f662d29044b4af9fc904cba04))
* **plugins:** improve netrw highlights ([2fcd752](https://github.com/RedsXDD/neopywal.nvim/commit/2fcd75248bfd765175503e06c242d09f5638821e))
* **plugins:** improve nvim_cmp highlights ([2504f53](https://github.com/RedsXDD/neopywal.nvim/commit/2504f536e3948c48da2a35282bc5132762e51b4a))
* **plugins:** improved bg color for TelescopeSelectionCaret ([e958d18](https://github.com/RedsXDD/neopywal.nvim/commit/e958d1895afdd0ea3bf2534f4600ff8079af6dd8))
* **plugins:** improved neotree highlights ([b57f0f4](https://github.com/RedsXDD/neopywal.nvim/commit/b57f0f4b00278129d9ff18c6d85b46449608b092))
* **plugins:** improved Noice.nvim border colors ([32dd459](https://github.com/RedsXDD/neopywal.nvim/commit/32dd459028ce5a7d22d6a1bdaaf1a2e73e5309b2))
* **plugins:** match GitGutter hi with Diffs ([6f15542](https://github.com/RedsXDD/neopywal.nvim/commit/6f15542cb676a2dffe11272bec1fa495b71e60f0))
* treesitter disables "default_fileformats" ([9dc4ed9](https://github.com/RedsXDD/neopywal.nvim/commit/9dc4ed9a1a0d0d1feec18596dc7152872c37ec47))
* **util.lua:** Added M.blend() which blends two colors together to create a new color. ([2cd8a6a](https://github.com/RedsXDD/neopywal.nvim/commit/2cd8a6a04d03fbc3b253cb3916b0a17c8eba2c06))
* **util:** `hexToRgb()` is now a global function ([ac51def](https://github.com/RedsXDD/neopywal.nvim/commit/ac51def7f4f46dbe1071d126786d8723273fc250))


### Bug Fixes

* **bufferline.lua:** Fixed bg color for modified symbol not being transparent. ([99df911](https://github.com/RedsXDD/neopywal.nvim/commit/99df911e9fda12947d3c6cae08d709a43f7630e6))
* **bufferline.lua:** Fixed bg color of non-current buffers with diagnostic informations. ([70f94b0](https://github.com/RedsXDD/neopywal.nvim/commit/70f94b0341b7d70fa7aa31e043a0b47ac5c85689))
* **compiler:** err_path separator on windows ([c95d214](https://github.com/RedsXDD/neopywal.nvim/commit/c95d2141c5dff9c124b953a9afdcd390d9e35d1b))
* **editor.lua:** Fixed `Float` and `Pmenu` transparency not being properly setup with winblend/pumblend. ([9d65c9b](https://github.com/RedsXDD/neopywal.nvim/commit/9d65c9b35f6da944fa69d4d99c1acc3164178b8a))
* **editor.lua:** fixed diagnostic background colors not matching SignColumn color. ([6f5eba8](https://github.com/RedsXDD/neopywal.nvim/commit/6f5eba852d59c111d251df9677be2fa947d01620))
* **editor.lua:** Fixed float window transparency colors. ([1183ef6](https://github.com/RedsXDD/neopywal.nvim/commit/1183ef60e729d8ecf939bd30edd2b8af1345bb0e))
* **editor.lua:** Fixed NormalFloat hi not being properly transparent with transparent opt. ([dc3e063](https://github.com/RedsXDD/neopywal.nvim/commit/dc3e063b80b7310c9afcc6fddf837c3c4b860fb3))
* **editor.lua:** Fixed Pmenu transparency with winblend option. ([a20a66f](https://github.com/RedsXDD/neopywal.nvim/commit/a20a66f77e886d5724059520fbc82c2694f8d58c))
* **editor.lua:** Fixed pmenu/floating window transparencies with o.winblend/o.pumblend. ([b2d1bd3](https://github.com/RedsXDD/neopywal.nvim/commit/b2d1bd3381c88a5fcfd363b684ecd78a3fbe822b))
* **editory.lua:** Fixed NormalNC poor dim highlighting on transparent terminals. ([7f666c0](https://github.com/RedsXDD/neopywal.nvim/commit/7f666c00d34982b25b98210db1b5e2894d2272e5))
* fallback colors not being applied properly ([e194960](https://github.com/RedsXDD/neopywal.nvim/commit/e194960dd0f12292cb633536cb981c02af18c2e1))
* **init.lua:** Fixed background color on Neovide with transparent option enabled. ([b2cb625](https://github.com/RedsXDD/neopywal.nvim/commit/b2cb62578b26dc4e6183236f9f15b32409d77409))
* **init.lua:** Fixed neovide transparency settings not being properly applied. ([a23b035](https://github.com/RedsXDD/neopywal.nvim/commit/a23b035cd7000ad4c650bc948591985170ae49f2))
* **init.lua:** Fixed terminal colorscheme not being properly applied. ([f1ab268](https://github.com/RedsXDD/neopywal.nvim/commit/f1ab2683c2f511573bb77324c1d6f70bdc901de9))
* **init.lua:** Fixed vim.cmd.hi("clear") not being properly called. ([80741eb](https://github.com/RedsXDD/neopywal.nvim/commit/80741eb963d8dd2bfcf7f826c7cb900ef5ff4e2a))
* **plugins.lua:** Fixed Noice.nvim tranparent progress background being black. ([57fb800](https://github.com/RedsXDD/neopywal.nvim/commit/57fb800ccc1c2dd2f6623b82ef3612927a36fd4a))
* removed plugin dependent highlight links. ([aecc15f](https://github.com/RedsXDD/neopywal.nvim/commit/aecc15ffa216cb91c7af4dc714a14a1e0e16dad9))
* **util.lua:** Added safe color generation checks. ([e51bb51](https://github.com/RedsXDD/neopywal.nvim/commit/e51bb51dcc77f691bd40698c23bf2dba4e016096))
* **utils/color:** accepting negative factors ([8ceb795](https://github.com/RedsXDD/neopywal.nvim/commit/8ceb7956d333736e13d0848ec769e134e576417f))


### Performance Improvements

* limit sum_colors() table ([cf497de](https://github.com/RedsXDD/neopywal.nvim/commit/cf497deb38612b9cdf16fd290bc07da6fb85e69a))


### Code Refactoring

* **bufferline.lua:** Added setup function for ease of custom user configuration. ([c076ba2](https://github.com/RedsXDD/neopywal.nvim/commit/c076ba2151f0b62315b033ee49a26b2d49dd919a))
* **bufferline.lua:** Improved bufferline theming. ([309a0fd](https://github.com/RedsXDD/neopywal.nvim/commit/309a0fd4d620cfb7ca1d5ed5e031082263261b06))
* **get_colors:** remove "transparent" key ([d93f299](https://github.com/RedsXDD/neopywal.nvim/commit/d93f2999be5681d86ce37d304c4d9023a11c189a))
* **init.lua:** Renamed `terminal` option to `terminal_colors`. ([490cb40](https://github.com/RedsXDD/neopywal.nvim/commit/490cb40802cd45056bef0505fa8e73644b9c0ad7))
* **init.lua:** Renamed `transparent` option to `transparent_background`. ([47e3989](https://github.com/RedsXDD/neopywal.nvim/commit/47e398955a535795bcdea8c494ca753539b274ff))
* **plugins:** drop ALE support ([01e2a49](https://github.com/RedsXDD/neopywal.nvim/commit/01e2a498009fff836f1306dafdbda5e0523c9e9a))
* update directory structure ([539209e](https://github.com/RedsXDD/neopywal.nvim/commit/539209e711436664a88fa587f1f7f2e06b9103c9))
