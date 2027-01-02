-- Written by tools/files_snapshot.py: this checkout's files, as the Files
-- demo shows them. Don't edit; run the script again.

return {
	root = "~/code/arbor",
	name = "arbor",
	-- A line a file: its path, its size in bytes, its git status.
	files = [[
.cargo/config.toml	123	
.github/actions/linux-ci/action.yml	1689	
.github/workflows/ci.yml	2391	
.github/workflows/package.yml	9454	
.github/workflows/release.yml	1730	
.gitignore	131	
AGENTS.md	1317	
ARCHITECTURE.md	19906	
CHECKLIST.md	38418	
CONTEXT.md	2556	
CONTRIBUTORS.md	9511	
Cargo.lock	162841	
Cargo.toml	3115	
GLOSSARY.md	1933	
LICENSE	1061	
README.md	4275	
THIRD_PARTY_NOTICES.md	40391	
apps/arbor/Cargo.toml	1130	
apps/arbor/build.rs	886	
apps/arbor/src/allocator.rs	3537	
apps/arbor/src/background.rs	7060	
apps/arbor/src/bin/arbor-engine.rs	1306	
apps/arbor/src/engine_commands.rs	1793	
apps/arbor/src/lib.rs	1734	
apps/arbor/src/main.rs	956	
apps/arbor/src/mcp_cli.rs	37668	
apps/arbor/src/plugin_cli.rs	10897	modified
apps/arbor/src/status_cli.rs	726	
apps/arbor/tests/background_engine.rs	3014	
apps/arbor/tests/cli.rs	1682	modified
apps/arbor/tests/no_zeron_host.rs	6810	
apps/arbor/tests/noop_browser.rs	497	
apps/zgx/.cargo/config.toml	117	
apps/zgx/.gitignore	61	
apps/zgx/Cargo.lock	185405	
apps/zgx/Cargo.toml	5014	
apps/zgx/README.md	22616	modified
apps/zgx/build.rs	2724	
apps/zgx/docs/composer.md	15201	
apps/zgx/docs/i18n.md	9234	modified
apps/zgx/docs/plugins.md	70946	modified
apps/zgx/docs/templates.md	15344	modified
apps/zgx/docs/themes.md	5867	modified
apps/zgx/docs/zgx-layout-probe.patch	3411	
apps/zgx/fonts/Figtree-Bold.ttf	39768	
apps/zgx/fonts/Figtree-Italic.ttf	40012	
apps/zgx/fonts/Figtree-Medium.ttf	39812	
apps/zgx/fonts/Figtree-OFL.txt	4388	
apps/zgx/fonts/Figtree-SemiBold.ttf	39832	
apps/zgx/fonts/Figtree.ttf	39792	
apps/zgx/fonts/Geist-Bold.ttf	128824	
apps/zgx/fonts/Geist-Italic.ttf	128284	
apps/zgx/fonts/Geist-Medium.ttf	127660	
apps/zgx/fonts/Geist-OFL.txt	4383	
apps/zgx/fonts/Geist-SemiBold.ttf	127872	
apps/zgx/fonts/Geist.ttf	126048	
apps/zgx/fonts/GeistMono-Medium.ttf	149328	
apps/zgx/fonts/GeistMono.ttf	148516	
apps/zgx/fonts/HankenGrotesk-Bold.ttf	67476	
apps/zgx/fonts/HankenGrotesk-Italic.ttf	70492	
apps/zgx/fonts/HankenGrotesk-Medium.ttf	67560	
apps/zgx/fonts/HankenGrotesk-OFL.txt	4402	
apps/zgx/fonts/HankenGrotesk-SemiBold.ttf	67504	
apps/zgx/fonts/HankenGrotesk.ttf	67548	
apps/zgx/fonts/InstrumentSerif-Italic.ttf	71592	
apps/zgx/fonts/InstrumentSerif-OFL.txt	4405	
apps/zgx/fonts/InstrumentSerif-Regular.ttf	70012	
apps/zgx/fonts/MartianMono-Medium.ttf	48920	
apps/zgx/fonts/MartianMono-OFL.txt	4390	
apps/zgx/fonts/MartianMono.ttf	48732	
apps/zgx/fonts/SchibstedGrotesk-Bold.ttf	101032	
apps/zgx/fonts/SchibstedGrotesk-Italic.ttf	102504	
apps/zgx/fonts/SchibstedGrotesk-Medium.ttf	100876	
apps/zgx/fonts/SchibstedGrotesk-OFL.txt	4406	
apps/zgx/fonts/SchibstedGrotesk-SemiBold.ttf	100996	
apps/zgx/fonts/SchibstedGrotesk.ttf	100492	
apps/zgx/native/dictation_permission.m	1049	modified
apps/zgx/pixels/Cargo.toml	107	
apps/zgx/pixels/src/lib.rs	2533	
apps/zgx/plugins-builtin/git/arbor-plugin.json	467	renamed
apps/zgx/plugins-builtin/git/arbor.luau	31637	renamed
apps/zgx/plugins-builtin/git/branch_row.luau	3019	modified
apps/zgx/plugins-builtin/git/changes.luau	23030	modified
apps/zgx/plugins-builtin/git/graph.luau	2531	
apps/zgx/plugins-builtin/git/history.luau	41209	modified
apps/zgx/plugins-builtin/git/icon.svg	689	
apps/zgx/plugins-builtin/git/init.luau	2939	modified
apps/zgx/plugins-builtin/git/locales/en.json	10870	
apps/zgx/plugins-builtin/git/locales/zh-Hans.json	10853	
apps/zgx/plugins-builtin/git/repo.luau	15018	modified
apps/zgx/plugins-builtin/git/service.luau	34999	modified
apps/zgx/plugins-builtin/git/view.luau	12614	modified
apps/zgx/plugins-builtin/git/words.luau	2388	modified
apps/zgx/plugins-builtin/github/arbor-plugin.json	808	renamed
apps/zgx/plugins-builtin/github/arbor.luau	31637	renamed
apps/zgx/plugins-builtin/github/badge.luau	1264	
apps/zgx/plugins-builtin/github/board.luau	16053	modified
apps/zgx/plugins-builtin/github/card_row.luau	1067	
apps/zgx/plugins-builtin/github/gh.luau	9216	modified
apps/zgx/plugins-builtin/github/git_history.luau	8121	modified
apps/zgx/plugins-builtin/github/git_slot.luau	2445	modified
apps/zgx/plugins-builtin/github/html.luau	11746	
apps/zgx/plugins-builtin/github/icon.svg	670	
apps/zgx/plugins-builtin/github/init.luau	1796	modified
apps/zgx/plugins-builtin/github/locales/en.json	9909	
apps/zgx/plugins-builtin/github/locales/zh-Hans.json	9979	
apps/zgx/plugins-builtin/github/notices.luau	2096	modified
apps/zgx/plugins-builtin/github/panel_row.luau	2807	modified
apps/zgx/plugins-builtin/github/pulls.luau	17371	modified
apps/zgx/plugins-builtin/github/viewer.luau	62037	modified
apps/zgx/plugins-builtin/github/watch.luau	12365	modified
apps/zgx/plugins-builtin/parallax-scenes/arbor-plugin.json	2694	renamed
apps/zgx/plugins-builtin/parallax-scenes/arbor.luau	31637	renamed
apps/zgx/plugins-builtin/parallax-scenes/art/aurora/far.webp	24276	
apps/zgx/plugins-builtin/parallax-scenes/art/aurora/near.webp	26242	
apps/zgx/plugins-builtin/parallax-scenes/art/aurora/sky.webp	40606	
apps/zgx/plugins-builtin/parallax-scenes/art/blossom/detail.webp	8078	
apps/zgx/plugins-builtin/parallax-scenes/art/blossom/far.webp	26318	
apps/zgx/plugins-builtin/parallax-scenes/art/blossom/near.webp	64486	
apps/zgx/plugins-builtin/parallax-scenes/art/blossom/sky.webp	46716	
apps/zgx/plugins-builtin/parallax-scenes/art/canyon/back.webp	60110	
apps/zgx/plugins-builtin/parallax-scenes/art/canyon/detail.webp	7542	
apps/zgx/plugins-builtin/parallax-scenes/art/canyon/mid.webp	60674	
apps/zgx/plugins-builtin/parallax-scenes/art/canyon/near.webp	52202	
apps/zgx/plugins-builtin/parallax-scenes/art/icebergs/back.webp	76476	
apps/zgx/plugins-builtin/parallax-scenes/art/icebergs/far.webp	85910	
apps/zgx/plugins-builtin/parallax-scenes/art/icebergs/near.webp	40828	
apps/zgx/plugins-builtin/parallax-scenes/art/lighthouse/far.webp	46686	
apps/zgx/plugins-builtin/parallax-scenes/art/lighthouse/near.webp	28706	
apps/zgx/plugins-builtin/parallax-scenes/art/lighthouse/sky.webp	42386	
apps/zgx/plugins-builtin/parallax-scenes/art/lotus/back.webp	85956	
apps/zgx/plugins-builtin/parallax-scenes/art/lotus/far.webp	120786	
apps/zgx/plugins-builtin/parallax-scenes/art/lotus/near.webp	56276	
apps/zgx/plugins-builtin/parallax-scenes/art/rooftops/back.webp	121274	
apps/zgx/plugins-builtin/parallax-scenes/art/rooftops/far.webp	112704	
apps/zgx/plugins-builtin/parallax-scenes/art/rooftops/near.webp	39508	
apps/zgx/plugins-builtin/parallax-scenes/art/saturnine/back.webp	45258	
apps/zgx/plugins-builtin/parallax-scenes/art/saturnine/detail.webp	4176	
apps/zgx/plugins-builtin/parallax-scenes/art/saturnine/far.webp	87460	
apps/zgx/plugins-builtin/parallax-scenes/art/saturnine/near.webp	8500	
apps/zgx/plugins-builtin/parallax-scenes/art/station/back.webp	67518	
apps/zgx/plugins-builtin/parallax-scenes/art/station/far.webp	86436	
apps/zgx/plugins-builtin/parallax-scenes/art/station/near.webp	53010	
apps/zgx/plugins-builtin/parallax-scenes/art/surf/back.webp	86802	
apps/zgx/plugins-builtin/parallax-scenes/art/surf/far.webp	105510	
apps/zgx/plugins-builtin/parallax-scenes/art/surf/near.webp	53704	
apps/zgx/plugins-builtin/parallax-scenes/art/terraces/back.webp	94720	
apps/zgx/plugins-builtin/parallax-scenes/art/terraces/far.webp	66138	
apps/zgx/plugins-builtin/parallax-scenes/art/terraces/near.webp	60772	
apps/zgx/plugins-builtin/parallax-scenes/art/violet-dusk/far.webp	36912	
apps/zgx/plugins-builtin/parallax-scenes/art/violet-dusk/near.webp	27976	
apps/zgx/plugins-builtin/parallax-scenes/art/violet-dusk/sky.webp	36066	
apps/zgx/plugins-builtin/parallax-scenes/art/volcano/back.webp	57316	
apps/zgx/plugins-builtin/parallax-scenes/art/volcano/far.webp	55842	
apps/zgx/plugins-builtin/parallax-scenes/art/volcano/near.webp	32976	
apps/zgx/plugins-builtin/parallax-scenes/art/wheat/back.webp	62764	
apps/zgx/plugins-builtin/parallax-scenes/art/wheat/far.webp	74368	
apps/zgx/plugins-builtin/parallax-scenes/art/wheat/near.webp	34008	
apps/zgx/plugins-builtin/parallax-scenes/icon.svg	247	
apps/zgx/plugins-builtin/parallax-scenes/init.luau	2448	modified
apps/zgx/plugins-builtin/parallax-scenes/locales/en.json	383	
apps/zgx/plugins-builtin/parallax-scenes/locales/zh-Hans.json	373	
apps/zgx/plugins-builtin/parallax-scenes/scenes.luau	1409	
apps/zgx/plugins-dev/README.md	13347	modified
apps/zgx/plugins-dev/account-pin/arbor-plugin.json	343	renamed
apps/zgx/plugins-dev/account-pin/arbor.luau	31637	renamed
apps/zgx/plugins-dev/account-pin/init.luau	304	modified
apps/zgx/plugins-dev/account-pin/service.luau	1026	modified
apps/zgx/plugins-dev/account-rotate/arbor-plugin.json	358	renamed
apps/zgx/plugins-dev/account-rotate/arbor.luau	31637	renamed
apps/zgx/plugins-dev/account-rotate/init.luau	499	modified
apps/zgx/plugins-dev/account-rotate/service.luau	1490	modified
apps/zgx/plugins-dev/checkout-status/arbor-plugin.json	664	renamed
apps/zgx/plugins-dev/checkout-status/arbor.luau	31637	renamed
apps/zgx/plugins-dev/checkout-status/init.luau	1171	modified
apps/zgx/plugins-dev/checkout-status/service.luau	1014	modified
apps/zgx/plugins-dev/compact-sidebar/arbor-plugin.json	260	renamed
apps/zgx/plugins-dev/compact-sidebar/arbor.luau	31637	renamed
apps/zgx/plugins-dev/compact-sidebar/init.luau	74	
apps/zgx/plugins-dev/compact-sidebar/sidebar.luau	2144	modified
apps/zgx/plugins-dev/composer-cat/arbor-plugin.json	223	renamed
apps/zgx/plugins-dev/composer-cat/arbor.luau	31637	renamed
apps/zgx/plugins-dev/composer-cat/art-src/sprite.py	3632	
apps/zgx/plugins-dev/composer-cat/art/cat-blink.png	409	
apps/zgx/plugins-dev/composer-cat/art/cat-ear.png	418	
apps/zgx/plugins-dev/composer-cat/art/cat-idle.png	421	
apps/zgx/plugins-dev/composer-cat/art/cat-tail-out.png	420	
apps/zgx/plugins-dev/composer-cat/art/cat-tail-over.png	423	
apps/zgx/plugins-dev/composer-cat/init.luau	2429	modified
apps/zgx/plugins-dev/focus/arbor-plugin.json	283	renamed
apps/zgx/plugins-dev/focus/arbor.luau	31637	renamed
apps/zgx/plugins-dev/focus/init.luau	1109	modified
apps/zgx/plugins-dev/install.sh	1377	modified
apps/zgx/plugins-dev/keep-going/arbor-plugin.json	344	renamed
apps/zgx/plugins-dev/keep-going/arbor.luau	31637	renamed
apps/zgx/plugins-dev/keep-going/init.luau	269	modified
apps/zgx/plugins-dev/keep-going/service.luau	619	modified
apps/zgx/plugins-dev/md-hello/arbor-plugin.json	315	renamed
apps/zgx/plugins-dev/md-hello/arbor.luau	31637	renamed
apps/zgx/plugins-dev/md-hello/init.luau	521	modified
apps/zgx/plugins-dev/notes-tool/arbor-plugin.json	704	renamed
apps/zgx/plugins-dev/notes-tool/arbor.luau	31637	renamed
apps/zgx/plugins-dev/notes-tool/init.luau	674	modified
apps/zgx/plugins-dev/ping/arbor-plugin.json	238	renamed
apps/zgx/plugins-dev/ping/arbor.luau	31637	renamed
apps/zgx/plugins-dev/ping/init.luau	1461	modified
apps/zgx/plugins-dev/session-status/arbor-plugin.json	246	renamed
apps/zgx/plugins-dev/session-status/arbor.luau	31637	renamed
apps/zgx/plugins-dev/session-status/init.luau	551	modified
apps/zgx/plugins-dev/session-words/arbor-plugin.json	276	renamed
apps/zgx/plugins-dev/session-words/arbor.luau	31637	renamed
apps/zgx/plugins-dev/session-words/init.luau	584	modified
apps/zgx/plugins-dev/session-words/locales/en.json	225	
apps/zgx/plugins-dev/session-words/locales/zh-Hans.json	211	
apps/zgx/plugins-dev/settings-demo/arbor-plugin.json	1852	renamed
apps/zgx/plugins-dev/settings-demo/arbor.luau	31637	renamed
apps/zgx/plugins-dev/settings-demo/init.luau	1006	modified
apps/zgx/plugins-sdk/arbor.luau	31637	renamed
apps/zgx/scripts/composer_frames.py	7517	modified
apps/zgx/scripts/scroll_bench.py	43810	modified
apps/zgx/scripts/smoke.sh	4486	modified
apps/zgx/scripts/smoke_agent.py	3980	
apps/zgx/scripts/smoke_rpc.py	2006	
apps/zgx/sounds/attention.wav	124844	
apps/zgx/sounds/done.wav	99884	
apps/zgx/sounds/request.wav	115244	
apps/zgx/src/about.rs	23600	
apps/zgx/src/access_mode_tests.rs	2078	
apps/zgx/src/acp_registry.rs	10272	
apps/zgx/src/activity_cost_tests.rs	51437	
apps/zgx/src/agents.rs	109218	
apps/zgx/src/appshots/macos.rs	41115	
apps/zgx/src/appshots/mod.rs	26497	
apps/zgx/src/audit_shots.rs	9424	
apps/zgx/src/auth.rs	1465	
apps/zgx/src/bots.rs	18978	
apps/zgx/src/call.rs	12296	
apps/zgx/src/carried_settings.rs	4396	
apps/zgx/src/chat.rs	365388	modified
apps/zgx/src/chat_pending_tests.rs	11922	
apps/zgx/src/chat_stream_tests.rs	2741	
apps/zgx/src/chip_copy_tests.rs	5123	
apps/zgx/src/completion.rs	12377	modified
apps/zgx/src/composer_atoms_tests.rs	35006	modified
apps/zgx/src/composer_layout_tests.rs	4603	
apps/zgx/src/composer_metrics_tests.rs	9773	
apps/zgx/src/composer_motion_tests.rs	14086	
apps/zgx/src/desktop_blur.rs	5990	
apps/zgx/src/dev.rs	2349	
apps/zgx/src/dictation.rs	46425	modified
apps/zgx/src/dictation/meter.rs	4884	
apps/zgx/src/drop_tests.rs	14594	
apps/zgx/src/editor_menu.rs	15723	
apps/zgx/src/editor_scroll_tests.rs	8951	
apps/zgx/src/engine/lists.rs	13151	
apps/zgx/src/engine/manager.rs	17058	modified
apps/zgx/src/engine/mod.rs	14207	
apps/zgx/src/engine/rpc.rs	26812	
apps/zgx/src/engine_update.rs	8596	
apps/zgx/src/favicons.rs	4970	
apps/zgx/src/fetching.rs	3721	
apps/zgx/src/files.rs	50820	
apps/zgx/src/fit_tests.rs	29173	
apps/zgx/src/focus_tests.rs	5104	
apps/zgx/src/fonts.rs	3726	
apps/zgx/src/gif_tests.rs	1772	
apps/zgx/src/haptics.rs	631	
apps/zgx/src/heap.rs	1187	
apps/zgx/src/heavier_text.rs	2395	
apps/zgx/src/hit_sweep_tests.rs	9022	
apps/zgx/src/hit_tests.rs	3470	
apps/zgx/src/i18n_tests.rs	14555	
apps/zgx/src/images.rs	4123	
apps/zgx/src/label_fade_tests.rs	2338	
apps/zgx/src/lead_reply.rs	8373	
apps/zgx/src/links.rs	4359	modified
apps/zgx/src/live_frames_fixture.json	4716	
apps/zgx/src/long_thread_tests.rs	5448	
apps/zgx/src/main.rs	98299	modified
apps/zgx/src/math.rs	6108	
apps/zgx/src/mcp.rs	29980	
apps/zgx/src/menu_bar.rs	13734	modified
apps/zgx/src/menu_bar_tests.rs	18054	modified
apps/zgx/src/menu_tests.rs	10207	modified
apps/zgx/src/mermaid.rs	29214	
apps/zgx/src/palette_focus_tests.rs	9403	
apps/zgx/src/pasted.rs	3301	
apps/zgx/src/picker_settle_tests.rs	2425	
apps/zgx/src/picture_aspect_tests.rs	1922	
apps/zgx/src/placement_tests.rs	3005	
apps/zgx/src/plugins/commands.rs	43	
apps/zgx/src/plugins/consent.rs	16752	modified
apps/zgx/src/plugins/db.rs	7618	
apps/zgx/src/plugins/elements.rs	10999	modified
apps/zgx/src/plugins/examples_tests.rs	200810	modified
apps/zgx/src/plugins/file_events.rs	16058	
apps/zgx/src/plugins/file_events_windows.rs	22436	modified
apps/zgx/src/plugins/github.rs	24156	
apps/zgx/src/plugins/host_bar.rs	36859	modified
apps/zgx/src/plugins/hotkeys_tests.rs	8484	modified
apps/zgx/src/plugins/live.rs	45505	modified
apps/zgx/src/plugins/loading_tests.rs	39847	modified
apps/zgx/src/plugins/locales.rs	2979	
apps/zgx/src/plugins/looks.rs	9265	modified
apps/zgx/src/plugins/markdown_tests.rs	3105	modified
apps/zgx/src/plugins/mod.rs	232168	modified
apps/zgx/src/plugins/official.rs	15225	modified
apps/zgx/src/plugins/plugin_menus.rs	2932	
apps/zgx/src/plugins/preview.rs	71532	modified
apps/zgx/src/plugins/records.rs	9345	
apps/zgx/src/plugins/recovery.rs	14240	modified
apps/zgx/src/plugins/retired_themes.rs	7948	
apps/zgx/src/plugins/settings.rs	33323	modified
apps/zgx/src/plugins/store.rs	1620	
apps/zgx/src/plugins/surfaces.rs	9767	modified
apps/zgx/src/plugins/template_consent.rs	10041	modified
apps/zgx/src/plugins/templates.rs	6585	
apps/zgx/src/plugins/tokens.rs	4268	modified
apps/zgx/src/popups_tests.rs	2165	
apps/zgx/src/previews.rs	10039	modified
apps/zgx/src/projects.rs	5000	
apps/zgx/src/quit_prompt.rs	6025	
apps/zgx/src/relaunch.rs	8527	
apps/zgx/src/route_motion_tests.rs	48628	modified
apps/zgx/src/scroll_script_tests.rs	9916	
apps/zgx/src/session_home.rs	4877	modified
apps/zgx/src/sessions.rs	116663	
apps/zgx/src/settings.rs	25028	modified
apps/zgx/src/shell_tests.rs	35651	
apps/zgx/src/shortcut_tests.rs	26717	
apps/zgx/src/slide_bench_tests.rs	5134	
apps/zgx/src/speech.rs	32798	
apps/zgx/src/split_tests.rs	88273	modified
apps/zgx/src/system_sound.rs	2307	
apps/zgx/src/terminal.rs	31158	
apps/zgx/src/themes.rs	18257	modified
apps/zgx/src/tool_details.rs	19504	
apps/zgx/src/transcript_paint_tests.rs	8243	
apps/zgx/src/transcript_scroll_tests.rs	11263	modified
apps/zgx/src/transparency.rs	2744	
apps/zgx/src/updates.rs	10736	
apps/zgx/src/visuals.rs	53847	
apps/zgx/src/visuals_tests.rs	28082	modified
apps/zgx/src/voice_services.rs	9133	
apps/zgx/src/waiting_toast_tests.rs	5349	
apps/zgx/src/window_buttons_tests.rs	12546	modified
apps/zgx/src/windows_install.rs	5772	modified
apps/zgx/tests/archived_list.rs	3965	
apps/zgx/tests/chat_drop.rs	5447	
apps/zgx/tests/chat_paste.rs	2305	
apps/zgx/tests/chat_window.rs	3612	
apps/zgx/tests/cli.rs	2646	modified
apps/zgx/tests/design_lint.rs	5698	
apps/zgx/tests/dictation.rs	25851	
apps/zgx/tests/full_screen_titlebar.rs	4661	
apps/zgx/tests/hover_cards.rs	4850	
apps/zgx/tests/leftovers.rs	13612	
apps/zgx/tests/mention_ellipsis_a11y.rs	5394	
apps/zgx/tests/onboarding_continue_ink.rs	2093	
apps/zgx/tests/pointer_cursor.rs	4163	
apps/zgx/tests/reload.rs	46425	
apps/zgx/tests/scroll_torture.rs	4186	
apps/zgx/tests/sidebar_row_ink.rs	3549	modified
apps/zgx/tests/streaming_cost.rs	4511	
apps/zgx/tests/streaming_veil_replay.rs	19817	
apps/zgx/tests/submenu_corridor.rs	6918	
apps/zgx/tests/syntax.rs	1143	
apps/zgx/tests/thought_streaming.rs	3309	
apps/zgx/tests/ui_errors.rs	10378	
apps/zgx/tests/v0327_luau_stability.rs	9654	
apps/zgx/tools/emoji_data.py	3315	
apps/zgx/tools/file_icons.py	2945	
apps/zgx/tools/files_snapshot.py	7334	modified
apps/zgx/tools/i18n.py	16582	modified
apps/zgx/tools/icon_svgs.py	763	
apps/zgx/tools/lead_portrait.py	7160	
apps/zgx/tools/palette.py	2828	
apps/zgx/tools/theme_shots.sh	929	modified
apps/zgx/ui/.luaurc	137	
apps/zgx/ui/account/agents.luau	4508	
apps/zgx/ui/account/bots.luau	3979	
apps/zgx/ui/account/lead.luau	5316	
apps/zgx/ui/account/mcp.luau	3048	
apps/zgx/ui/account/projects.luau	2438	
apps/zgx/ui/account/registry.luau	1451	
apps/zgx/ui/account/sessions.luau	6536	
apps/zgx/ui/account/task_changes.luau	2174	
apps/zgx/ui/activity_fixture.luau	728	
apps/zgx/ui/activity_rows_fixture.luau	1193	
apps/zgx/ui/agent_marks_fixture.luau	3960	modified
apps/zgx/ui/app.luau	619	
apps/zgx/ui/assets/art/plate-1-night.jpg	320553	
apps/zgx/ui/assets/art/plate-2-bluehour.jpg	288497	
apps/zgx/ui/assets/art/plate-3-sunrise.jpg	303228	
apps/zgx/ui/assets/cards/aqueduct/back.webp	74958	
apps/zgx/ui/assets/cards/aqueduct/far.webp	74786	
apps/zgx/ui/assets/cards/aqueduct/near.webp	37784	
apps/zgx/ui/assets/cards/aurora/far.webp	24276	
apps/zgx/ui/assets/cards/aurora/near.webp	26242	
apps/zgx/ui/assets/cards/aurora/sky.webp	40606	
apps/zgx/ui/assets/cards/bamboo/back.webp	93238	
apps/zgx/ui/assets/cards/bamboo/detail.webp	23580	
apps/zgx/ui/assets/cards/bamboo/mid.webp	143910	
apps/zgx/ui/assets/cards/bamboo/near.webp	104074	
apps/zgx/ui/assets/cards/black-hole/back.webp	64326	
apps/zgx/ui/assets/cards/black-hole/far.webp	59522	
apps/zgx/ui/assets/cards/black-hole/near.webp	63630	
apps/zgx/ui/assets/cards/blossom/detail.webp	8078	
apps/zgx/ui/assets/cards/blossom/far.webp	26318	
apps/zgx/ui/assets/cards/blossom/near.webp	64486	
apps/zgx/ui/assets/cards/blossom/sky.webp	46716	
apps/zgx/ui/assets/cards/canyon/back.webp	60110	
apps/zgx/ui/assets/cards/canyon/detail.webp	7542	
apps/zgx/ui/assets/cards/canyon/mid.webp	60674	
apps/zgx/ui/assets/cards/canyon/near.webp	52202	
apps/zgx/ui/assets/cards/crystals/back.webp	96708	
apps/zgx/ui/assets/cards/crystals/far.webp	47618	
apps/zgx/ui/assets/cards/crystals/near.webp	36482	
apps/zgx/ui/assets/cards/dunes/detail.webp	4778	
apps/zgx/ui/assets/cards/dunes/far.webp	58032	
apps/zgx/ui/assets/cards/dunes/near.webp	28080	
apps/zgx/ui/assets/cards/dunes/sky.webp	45632	
apps/zgx/ui/assets/cards/forest/back.webp	96536	
apps/zgx/ui/assets/cards/forest/detail.webp	6520	
apps/zgx/ui/assets/cards/forest/mid.webp	154118	
apps/zgx/ui/assets/cards/forest/near.webp	94484	
apps/zgx/ui/assets/cards/icebergs/back.webp	76476	
apps/zgx/ui/assets/cards/icebergs/far.webp	85910	
apps/zgx/ui/assets/cards/icebergs/near.webp	40828	
apps/zgx/ui/assets/cards/kelp/back.webp	94200	
apps/zgx/ui/assets/cards/kelp/detail.webp	11246	
apps/zgx/ui/assets/cards/kelp/mid.webp	143710	
apps/zgx/ui/assets/cards/kelp/near.webp	112146	
apps/zgx/ui/assets/cards/lighthouse/far.webp	46686	
apps/zgx/ui/assets/cards/lighthouse/near.webp	28706	
apps/zgx/ui/assets/cards/lighthouse/sky.webp	42386	
apps/zgx/ui/assets/cards/lotus/back.webp	85956	
apps/zgx/ui/assets/cards/lotus/far.webp	120786	
apps/zgx/ui/assets/cards/lotus/near.webp	56276	
apps/zgx/ui/assets/cards/manifest.json	9572	
apps/zgx/ui/assets/cards/mycelium/back.webp	141838	
apps/zgx/ui/assets/cards/mycelium/far.webp	118022	
apps/zgx/ui/assets/cards/mycelium/near.webp	71466	
apps/zgx/ui/assets/cards/ravine/back.webp	104530	
apps/zgx/ui/assets/cards/ravine/detail.webp	26298	
apps/zgx/ui/assets/cards/ravine/mid.webp	105972	
apps/zgx/ui/assets/cards/ravine/near.webp	95658	
apps/zgx/ui/assets/cards/rooftops/back.webp	121274	
apps/zgx/ui/assets/cards/rooftops/far.webp	112704	
apps/zgx/ui/assets/cards/rooftops/near.webp	39508	
apps/zgx/ui/assets/cards/ruins/back.webp	104974	
apps/zgx/ui/assets/cards/ruins/far.webp	134982	
apps/zgx/ui/assets/cards/ruins/near.webp	77978	
apps/zgx/ui/assets/cards/salt-flats/back.webp	62390	
apps/zgx/ui/assets/cards/salt-flats/far.webp	86476	
apps/zgx/ui/assets/cards/salt-flats/near.webp	24446	
apps/zgx/ui/assets/cards/saturnine/back.webp	45258	
apps/zgx/ui/assets/cards/saturnine/detail.webp	4176	
apps/zgx/ui/assets/cards/saturnine/far.webp	87460	
apps/zgx/ui/assets/cards/saturnine/near.webp	8500	
apps/zgx/ui/assets/cards/station/back.webp	67518	
apps/zgx/ui/assets/cards/station/far.webp	86436	
apps/zgx/ui/assets/cards/station/near.webp	53010	
apps/zgx/ui/assets/cards/surf/back.webp	86802	
apps/zgx/ui/assets/cards/surf/far.webp	105510	
apps/zgx/ui/assets/cards/surf/near.webp	53704	
apps/zgx/ui/assets/cards/terraces/back.webp	94720	
apps/zgx/ui/assets/cards/terraces/far.webp	66138	
apps/zgx/ui/assets/cards/terraces/near.webp	60772	
apps/zgx/ui/assets/cards/tram/back.webp	90600	
apps/zgx/ui/assets/cards/tram/far.webp	119128	
apps/zgx/ui/assets/cards/tram/near.webp	35590	
apps/zgx/ui/assets/cards/violet-dusk/far.webp	36912	
apps/zgx/ui/assets/cards/violet-dusk/near.webp	27976	
apps/zgx/ui/assets/cards/violet-dusk/sky.webp	36066	
apps/zgx/ui/assets/cards/volcano/back.webp	57316	
apps/zgx/ui/assets/cards/volcano/far.webp	55842	
apps/zgx/ui/assets/cards/volcano/near.webp	32976	
apps/zgx/ui/assets/cards/wheat/back.webp	62764	
apps/zgx/ui/assets/cards/wheat/far.webp	74368	
apps/zgx/ui/assets/cards/wheat/near.webp	34008	
apps/zgx/ui/assets/composer/shell.png	77142	
apps/zgx/ui/assets/composer/transcript.png	87785	
apps/zgx/ui/assets/favicons/arbor.png	2195	renamed
apps/zgx/ui/assets/favicons/flint.png	2827	
apps/zgx/ui/assets/favicons/ios.png	4038	
apps/zgx/ui/assets/favicons/marigold.png	3405	
apps/zgx/ui/assets/favicons/zgx.png	1526	
apps/zgx/ui/assets/icons/acp-registry.svg	2325	
apps/zgx/ui/assets/icons/antigravity-mark.png	12862	
apps/zgx/ui/assets/icons/antigravity-mark.svg	7323	
apps/zgx/ui/assets/icons/arbor-mark.svg	443	renamed
apps/zgx/ui/assets/icons/claude-mark.svg	1944	
apps/zgx/ui/assets/icons/cohere-mark.svg	691	
apps/zgx/ui/assets/icons/cursor-mark.svg	541	
apps/zgx/ui/assets/icons/devin-mark.svg	1382	
apps/zgx/ui/assets/icons/files/LICENSE.symbols	1074	
apps/zgx/ui/assets/icons/files/dark/files/angular-component.svg	403	
apps/zgx/ui/assets/icons/files/dark/files/angular-directive.svg	407	
apps/zgx/ui/assets/icons/files/dark/files/angular-guard.svg	407	
apps/zgx/ui/assets/icons/files/dark/files/angular-module.svg	407	
apps/zgx/ui/assets/icons/files/dark/files/angular-pipe.svg	407	
apps/zgx/ui/assets/icons/files/dark/files/angular-service.svg	403	
apps/zgx/ui/assets/icons/files/dark/files/angular.svg	403	
apps/zgx/ui/assets/icons/files/dark/files/animate.svg	3214	
apps/zgx/ui/assets/icons/files/dark/files/astro.svg	2422	
apps/zgx/ui/assets/icons/files/dark/files/audio.svg	424	
apps/zgx/ui/assets/icons/files/dark/files/babel.svg	1892	
apps/zgx/ui/assets/icons/files/dark/files/biome.svg	387	
apps/zgx/ui/assets/icons/files/dark/files/brackets-blue.svg	1490	
apps/zgx/ui/assets/icons/files/dark/files/brackets-gray.svg	1490	
apps/zgx/ui/assets/icons/files/dark/files/brackets-green.svg	1490	
apps/zgx/ui/assets/icons/files/dark/files/brackets-orange.svg	1490	
apps/zgx/ui/assets/icons/files/dark/files/brackets-pink.svg	1490	
apps/zgx/ui/assets/icons/files/dark/files/brackets-purple.svg	1490	
apps/zgx/ui/assets/icons/files/dark/files/brackets-red.svg	1490	
apps/zgx/ui/assets/icons/files/dark/files/brackets-sky.svg	1490	
apps/zgx/ui/assets/icons/files/dark/files/brackets-yellow.svg	1490	
apps/zgx/ui/assets/icons/files/dark/files/browserslist.svg	3204	
apps/zgx/ui/assets/icons/files/dark/files/bruno.svg	3900	
apps/zgx/ui/assets/icons/files/dark/files/bun.svg	9098	
apps/zgx/ui/assets/icons/files/dark/files/c.svg	1492	
apps/zgx/ui/assets/icons/files/dark/files/caddy.svg	4003	
apps/zgx/ui/assets/icons/files/dark/files/capacitor.svg	442	
apps/zgx/ui/assets/icons/files/dark/files/clapper.svg	482	
apps/zgx/ui/assets/icons/files/dark/files/claude.svg	9517	
apps/zgx/ui/assets/icons/files/dark/files/clojure.svg	2642	
apps/zgx/ui/assets/icons/files/dark/files/cloudflare-workers.svg	1517	
apps/zgx/ui/assets/icons/files/dark/files/cmake.svg	356	
apps/zgx/ui/assets/icons/files/dark/files/code-blue.svg	502	
apps/zgx/ui/assets/icons/files/dark/files/code-gray.svg	502	
apps/zgx/ui/assets/icons/files/dark/files/code-green.svg	502	
apps/zgx/ui/assets/icons/files/dark/files/code-orange.svg	496	
apps/zgx/ui/assets/icons/files/dark/files/code-pink.svg	502	
apps/zgx/ui/assets/icons/files/dark/files/code-purple.svg	502	
apps/zgx/ui/assets/icons/files/dark/files/code-red.svg	496	
apps/zgx/ui/assets/icons/files/dark/files/code-sky.svg	502	
apps/zgx/ui/assets/icons/files/dark/files/code-yellow.svg	496	
apps/zgx/ui/assets/icons/files/dark/files/coffeescript.svg	782	
apps/zgx/ui/assets/icons/files/dark/files/coldfusion.svg	2058	
apps/zgx/ui/assets/icons/files/dark/files/compressed.svg	1003	
apps/zgx/ui/assets/icons/files/dark/files/contentlayer.svg	2708	
apps/zgx/ui/assets/icons/files/dark/files/cplus.svg	1908	
apps/zgx/ui/assets/icons/files/dark/files/crystal.svg	300	
apps/zgx/ui/assets/icons/files/dark/files/csharp.svg	1771	
apps/zgx/ui/assets/icons/files/dark/files/csv.svg	6308	
apps/zgx/ui/assets/icons/files/dark/files/cucumber.svg	4132	
apps/zgx/ui/assets/icons/files/dark/files/cuda.svg	1397	
apps/zgx/ui/assets/icons/files/dark/files/cursor.svg	794	
apps/zgx/ui/assets/icons/files/dark/files/cypress.svg	1631	
apps/zgx/ui/assets/icons/files/dark/files/dart.svg	843	
apps/zgx/ui/assets/icons/files/dark/files/database.svg	4865	
apps/zgx/ui/assets/icons/files/dark/files/deno.svg	2026	
apps/zgx/ui/assets/icons/files/dark/files/docker-green.svg	5200	
apps/zgx/ui/assets/icons/files/dark/files/docker-orange.svg	5200	
apps/zgx/ui/assets/icons/files/dark/files/docker-pink.svg	5199	
apps/zgx/ui/assets/icons/files/dark/files/docker-purple.svg	5200	
apps/zgx/ui/assets/icons/files/dark/files/docker-red.svg	5198	
apps/zgx/ui/assets/icons/files/dark/files/docker-yellow.svg	5201	
apps/zgx/ui/assets/icons/files/dark/files/docker.svg	3562	
apps/zgx/ui/assets/icons/files/dark/files/document.svg	437	
apps/zgx/ui/assets/icons/files/dark/files/docusaurus.svg	19660	
apps/zgx/ui/assets/icons/files/dark/files/drawio.svg	539	
apps/zgx/ui/assets/icons/files/dark/files/drizzle.svg	1166	
apps/zgx/ui/assets/icons/files/dark/files/dts.svg	2901	
apps/zgx/ui/assets/icons/files/dark/files/dune.svg	1007	
apps/zgx/ui/assets/icons/files/dark/files/earthfile.svg	3322	
apps/zgx/ui/assets/icons/files/dark/files/editorconfig.svg	8957	
apps/zgx/ui/assets/icons/files/dark/files/elixir.svg	779	
apps/zgx/ui/assets/icons/files/dark/files/erlang.svg	839	
apps/zgx/ui/assets/icons/files/dark/files/eslint.svg	1523	
apps/zgx/ui/assets/icons/files/dark/files/exe.svg	1328	
apps/zgx/ui/assets/icons/files/dark/files/expressive-code.svg	48148	
apps/zgx/ui/assets/icons/files/dark/files/firebase.svg	1370	
apps/zgx/ui/assets/icons/files/dark/files/font.svg	3714	
apps/zgx/ui/assets/icons/files/dark/files/fortran.svg	2626	
apps/zgx/ui/assets/icons/files/dark/files/fresh.svg	3034	
apps/zgx/ui/assets/icons/files/dark/files/fsharp.svg	646	
apps/zgx/ui/assets/icons/files/dark/files/func.svg	800	
apps/zgx/ui/assets/icons/files/dark/files/gatsby.svg	832	
apps/zgx/ui/assets/icons/files/dark/files/gdextension.svg	1366	
apps/zgx/ui/assets/icons/files/dark/files/gdignore.svg	1366	
apps/zgx/ui/assets/icons/files/dark/files/gdproject.svg	1366	
apps/zgx/ui/assets/icons/files/dark/files/gdscript.svg	1366	
apps/zgx/ui/assets/icons/files/dark/files/gdshader.svg	1366	
apps/zgx/ui/assets/icons/files/dark/files/gear.svg	1168	
apps/zgx/ui/assets/icons/files/dark/files/gif.svg	1291	
apps/zgx/ui/assets/icons/files/dark/files/git.svg	1119	
apps/zgx/ui/assets/icons/files/dark/files/github.svg	1407	
apps/zgx/ui/assets/icons/files/dark/files/gitlab.svg	1933	
apps/zgx/ui/assets/icons/files/dark/files/gleam.svg	5299	
apps/zgx/ui/assets/icons/files/dark/files/globe.svg	668	
apps/zgx/ui/assets/icons/files/dark/files/go-green.svg	3198	
apps/zgx/ui/assets/icons/files/dark/files/go-orange.svg	3198	
apps/zgx/ui/assets/icons/files/dark/files/go-pink.svg	3198	
apps/zgx/ui/assets/icons/files/dark/files/go-purple.svg	3198	
apps/zgx/ui/assets/icons/files/dark/files/go-red.svg	3198	
apps/zgx/ui/assets/icons/files/dark/files/go-yellow.svg	3198	
apps/zgx/ui/assets/icons/files/dark/files/go.svg	3223	
apps/zgx/ui/assets/icons/files/dark/files/gradle.svg	3215	
apps/zgx/ui/assets/icons/files/dark/files/graphql.svg	2102	
apps/zgx/ui/assets/icons/files/dark/files/gulp.svg	543	
apps/zgx/ui/assets/icons/files/dark/files/h.svg	694	
apps/zgx/ui/assets/icons/files/dark/files/haml.svg	2899	
apps/zgx/ui/assets/icons/files/dark/files/haskell.svg	487	
apps/zgx/ui/assets/icons/files/dark/files/http.svg	1942	
apps/zgx/ui/assets/icons/files/dark/files/hugo.svg	62148	
apps/zgx/ui/assets/icons/files/dark/files/i18n.svg	674	
apps/zgx/ui/assets/icons/files/dark/files/ignore.svg	1036	
apps/zgx/ui/assets/icons/files/dark/files/illustrator.svg	847	
apps/zgx/ui/assets/icons/files/dark/files/image.svg	403	
apps/zgx/ui/assets/icons/files/dark/files/ionic.svg	1216	
apps/zgx/ui/assets/icons/files/dark/files/java.svg	835	
apps/zgx/ui/assets/icons/files/dark/files/jenkins.svg	22368	
apps/zgx/ui/assets/icons/files/dark/files/jest.svg	3915	
apps/zgx/ui/assets/icons/files/dark/files/js-test.svg	2518	
apps/zgx/ui/assets/icons/files/dark/files/js.svg	2518	
apps/zgx/ui/assets/icons/files/dark/files/julia-markdown.svg	721	
apps/zgx/ui/assets/icons/files/dark/files/julia.svg	789	
apps/zgx/ui/assets/icons/files/dark/files/keystatic.svg	469	
apps/zgx/ui/assets/icons/files/dark/files/knip.svg	3192	
apps/zgx/ui/assets/icons/files/dark/files/kotlin.svg	234	
apps/zgx/ui/assets/icons/files/dark/files/kubb.svg	90663	
apps/zgx/ui/assets/icons/files/dark/files/laravel.svg	3156	
apps/zgx/ui/assets/icons/files/dark/files/license.svg	808	
apps/zgx/ui/assets/icons/files/dark/files/link.svg	1051	
apps/zgx/ui/assets/icons/files/dark/files/liquid.svg	324	
apps/zgx/ui/assets/icons/files/dark/files/lock.svg	1150	
apps/zgx/ui/assets/icons/files/dark/files/lua.svg	780	
apps/zgx/ui/assets/icons/files/dark/files/luau.svg	770	
apps/zgx/ui/assets/icons/files/dark/files/lunaria.svg	5360	
apps/zgx/ui/assets/icons/files/dark/files/markdoc.svg	849	
apps/zgx/ui/assets/icons/files/dark/files/markdown.svg	330	
apps/zgx/ui/assets/icons/files/dark/files/maven.svg	2925	
apps/zgx/ui/assets/icons/files/dark/files/mdx.svg	362	
apps/zgx/ui/assets/icons/files/dark/files/minecraft.svg	561	
apps/zgx/ui/assets/icons/files/dark/files/mongo.svg	715	
apps/zgx/ui/assets/icons/files/dark/files/nest-controller.svg	12523	
apps/zgx/ui/assets/icons/files/dark/files/nest-decorator.svg	12523	
apps/zgx/ui/assets/icons/files/dark/files/nest-guard.svg	12523	
apps/zgx/ui/assets/icons/files/dark/files/nest-middleware.svg	12523	
apps/zgx/ui/assets/icons/files/dark/files/nest-service.svg	12523	
apps/zgx/ui/assets/icons/files/dark/files/nest.svg	12523	
apps/zgx/ui/assets/icons/files/dark/files/netlify.svg	1468	
apps/zgx/ui/assets/icons/files/dark/files/next.svg	730	
apps/zgx/ui/assets/icons/files/dark/files/nim.svg	1207	
apps/zgx/ui/assets/icons/files/dark/files/nix.svg	1061	
apps/zgx/ui/assets/icons/files/dark/files/node.svg	2446	
apps/zgx/ui/assets/icons/files/dark/files/nodemon.svg	2116	
apps/zgx/ui/assets/icons/files/dark/files/notebook.svg	359	
apps/zgx/ui/assets/icons/files/dark/files/npm.svg	621	
apps/zgx/ui/assets/icons/files/dark/files/nunjucks.svg	570	
apps/zgx/ui/assets/icons/files/dark/files/nuxt.svg	1224	
apps/zgx/ui/assets/icons/files/dark/files/nx.svg	2729	
apps/zgx/ui/assets/icons/files/dark/files/ocaml.svg	4456	
apps/zgx/ui/assets/icons/files/dark/files/orval.svg	12399	
apps/zgx/ui/assets/icons/files/dark/files/oxc.svg	1145	
apps/zgx/ui/assets/icons/files/dark/files/panda.svg	2020	
apps/zgx/ui/assets/icons/files/dark/files/patch.svg	1738	
apps/zgx/ui/assets/icons/files/dark/files/pdf.svg	7623	
apps/zgx/ui/assets/icons/files/dark/files/perl.svg	4711	
apps/zgx/ui/assets/icons/files/dark/files/photoshop.svg	1318	
apps/zgx/ui/assets/icons/files/dark/files/php.svg	2874	
apps/zgx/ui/assets/icons/files/dark/files/pkl.svg	3520	
apps/zgx/ui/assets/icons/files/dark/files/pnpm.svg	1915	
apps/zgx/ui/assets/icons/files/dark/files/postcss.svg	842	
apps/zgx/ui/assets/icons/files/dark/files/prettier.svg	5215	
apps/zgx/ui/assets/icons/files/dark/files/prisma.svg	641	
apps/zgx/ui/assets/icons/files/dark/files/proto.svg	1325	
apps/zgx/ui/assets/icons/files/dark/files/pug.svg	9882	
apps/zgx/ui/assets/icons/files/dark/files/pulumi.svg	2760	
apps/zgx/ui/assets/icons/files/dark/files/puppeteer.svg	13786	
apps/zgx/ui/assets/icons/files/dark/files/puzzle.svg	962	
apps/zgx/ui/assets/icons/files/dark/files/python.svg	1678	
apps/zgx/ui/assets/icons/files/dark/files/r.svg	1263	
apps/zgx/ui/assets/icons/files/dark/files/razor.svg	1303	
apps/zgx/ui/assets/icons/files/dark/files/react-test.svg	1004	
apps/zgx/ui/assets/icons/files/dark/files/react-ts.svg	956	
apps/zgx/ui/assets/icons/files/dark/files/react.svg	956	
apps/zgx/ui/assets/icons/files/dark/files/redux-actions.svg	2169	
apps/zgx/ui/assets/icons/files/dark/files/redux-effects.svg	2169	
apps/zgx/ui/assets/icons/files/dark/files/redux-facade.svg	2169	
apps/zgx/ui/assets/icons/files/dark/files/redux-reducer.svg	2169	
apps/zgx/ui/assets/icons/files/dark/files/redux-selector.svg	2169	
apps/zgx/ui/assets/icons/files/dark/files/rescript-interface.svg	2380	
apps/zgx/ui/assets/icons/files/dark/files/rescript.svg	1821	
apps/zgx/ui/assets/icons/files/dark/files/resource.svg	629	
apps/zgx/ui/assets/icons/files/dark/files/robot.svg	1326	
apps/zgx/ui/assets/icons/files/dark/files/rolldown.svg	549	
apps/zgx/ui/assets/icons/files/dark/files/rome.svg	2270	
apps/zgx/ui/assets/icons/files/dark/files/rsbuild.svg	68569	
apps/zgx/ui/assets/icons/files/dark/files/rslib.svg	141111	
apps/zgx/ui/assets/icons/files/dark/files/rspack.svg	92069	
apps/zgx/ui/assets/icons/files/dark/files/ruby.svg	1284	
apps/zgx/ui/assets/icons/files/dark/files/rust.svg	9930	
apps/zgx/ui/assets/icons/files/dark/files/sanity.svg	828	
apps/zgx/ui/assets/icons/files/dark/files/sass.svg	5436	
apps/zgx/ui/assets/icons/files/dark/files/sbt.svg	578	
apps/zgx/ui/assets/icons/files/dark/files/scala.svg	1993	
apps/zgx/ui/assets/icons/files/dark/files/severless.svg	467	
apps/zgx/ui/assets/icons/files/dark/files/shadcn.svg	331	
apps/zgx/ui/assets/icons/files/dark/files/shell.svg	342	
apps/zgx/ui/assets/icons/files/dark/files/slint.svg	865	
apps/zgx/ui/assets/icons/files/dark/files/solidity.svg	1064	
apps/zgx/ui/assets/icons/files/dark/files/statamic-antlers.svg	1494	
apps/zgx/ui/assets/icons/files/dark/files/storybook.svg	1993	
apps/zgx/ui/assets/icons/files/dark/files/stylelint.svg	2379	
apps/zgx/ui/assets/icons/files/dark/files/stylus.svg	698	
apps/zgx/ui/assets/icons/files/dark/files/supabase.svg	1132	
apps/zgx/ui/assets/icons/files/dark/files/svelte-service.svg	16727	
apps/zgx/ui/assets/icons/files/dark/files/svelte-ts.svg	14726	
apps/zgx/ui/assets/icons/files/dark/files/svelte.svg	14674	
apps/zgx/ui/assets/icons/files/dark/files/svg.svg	438	
apps/zgx/ui/assets/icons/files/dark/files/svx.svg	362	
apps/zgx/ui/assets/icons/files/dark/files/swc.svg	3077	
apps/zgx/ui/assets/icons/files/dark/files/swift.svg	1624	
apps/zgx/ui/assets/icons/files/dark/files/tailwind.svg	916	
apps/zgx/ui/assets/icons/files/dark/files/taskfile.svg	388	
apps/zgx/ui/assets/icons/files/dark/files/tauri.svg	1875	
apps/zgx/ui/assets/icons/files/dark/files/terraform.svg	358	
apps/zgx/ui/assets/icons/files/dark/files/tex.svg	644	
apps/zgx/ui/assets/icons/files/dark/files/text.svg	297	
apps/zgx/ui/assets/icons/files/dark/files/ts-test.svg	1977	
apps/zgx/ui/assets/icons/files/dark/files/ts-types.svg	1977	
apps/zgx/ui/assets/icons/files/dark/files/ts.svg	1977	
apps/zgx/ui/assets/icons/files/dark/files/tsconfig.svg	2269	
apps/zgx/ui/assets/icons/files/dark/files/turborepo.svg	1229	
apps/zgx/ui/assets/icons/files/dark/files/twig.svg	1078	
apps/zgx/ui/assets/icons/files/dark/files/typst.svg	344	
apps/zgx/ui/assets/icons/files/dark/files/unocss.svg	1031	
apps/zgx/ui/assets/icons/files/dark/files/uv.svg	473	
apps/zgx/ui/assets/icons/files/dark/files/v.svg	1368	
apps/zgx/ui/assets/icons/files/dark/files/vanilla-extract.svg	6630	
apps/zgx/ui/assets/icons/files/dark/files/vercel.svg	155	
apps/zgx/ui/assets/icons/files/dark/files/video.svg	490	
apps/zgx/ui/assets/icons/files/dark/files/visual-studio.svg	2980	
apps/zgx/ui/assets/icons/files/dark/files/vite.svg	711	
apps/zgx/ui/assets/icons/files/dark/files/vitest.svg	516	
apps/zgx/ui/assets/icons/files/dark/files/vue.svg	314	
apps/zgx/ui/assets/icons/files/dark/files/webgpu.svg	396	
apps/zgx/ui/assets/icons/files/dark/files/webpack.svg	2661	
apps/zgx/ui/assets/icons/files/dark/files/xml.svg	704	
apps/zgx/ui/assets/icons/files/dark/files/yaml.svg	255	
apps/zgx/ui/assets/icons/files/dark/files/yarn.svg	8511	
apps/zgx/ui/assets/icons/files/dark/files/yummacss.svg	874	
apps/zgx/ui/assets/icons/files/dark/files/zig.svg	368	
apps/zgx/ui/assets/icons/files/dark/folders/folder-actions.svg	2691	
apps/zgx/ui/assets/icons/files/dark/folders/folder-android.svg	6278	
apps/zgx/ui/assets/icons/files/dark/folders/folder-angular.svg	846	
apps/zgx/ui/assets/icons/files/dark/folders/folder-app.svg	1401	
apps/zgx/ui/assets/icons/files/dark/folders/folder-assets.svg	1260	
apps/zgx/ui/assets/icons/files/dark/folders/folder-aws.svg	2814	
apps/zgx/ui/assets/icons/files/dark/folders/folder-azure.svg	1316	
apps/zgx/ui/assets/icons/files/dark/folders/folder-blue-code.svg	1000	
apps/zgx/ui/assets/icons/files/dark/folders/folder-blue-outline.svg	655	
apps/zgx/ui/assets/icons/files/dark/folders/folder-blue.svg	636	
apps/zgx/ui/assets/icons/files/dark/folders/folder-bruno.svg	4242	
apps/zgx/ui/assets/icons/files/dark/folders/folder-build.svg	1273	
apps/zgx/ui/assets/icons/files/dark/folders/folder-changeset.svg	1350	
apps/zgx/ui/assets/icons/files/dark/folders/folder-claude.svg	10095	
apps/zgx/ui/assets/icons/files/dark/folders/folder-config.svg	1637	
apps/zgx/ui/assets/icons/files/dark/folders/folder-constants.svg	784	
apps/zgx/ui/assets/icons/files/dark/folders/folder-context.svg	778	
apps/zgx/ui/assets/icons/files/dark/folders/folder-core.svg	3832	
apps/zgx/ui/assets/icons/files/dark/folders/folder-cursor.svg	1247	
apps/zgx/ui/assets/icons/files/dark/folders/folder-cypress.svg	4612	
apps/zgx/ui/assets/icons/files/dark/folders/folder-database.svg	1533	
apps/zgx/ui/assets/icons/files/dark/folders/folder-docker.svg	4053	
apps/zgx/ui/assets/icons/files/dark/folders/folder-documents.svg	1090	
apps/zgx/ui/assets/icons/files/dark/folders/folder-drizzle.svg	1612	
apps/zgx/ui/assets/icons/files/dark/folders/folder-effects.svg	2691	
apps/zgx/ui/assets/icons/files/dark/folders/folder-expo.svg	1278	
apps/zgx/ui/assets/icons/files/dark/folders/folder-facade.svg	2691	
apps/zgx/ui/assets/icons/files/dark/folders/folder-firebase.svg	1822	
apps/zgx/ui/assets/icons/files/dark/folders/folder-fonts.svg	4414	
apps/zgx/ui/assets/icons/files/dark/folders/folder-github.svg	1865	
apps/zgx/ui/assets/icons/files/dark/folders/folder-gitlab.svg	2426	
apps/zgx/ui/assets/icons/files/dark/folders/folder-globe.svg	1145	
apps/zgx/ui/assets/icons/files/dark/folders/folder-godot.svg	1580	
apps/zgx/ui/assets/icons/files/dark/folders/folder-gradle.svg	3664	
apps/zgx/ui/assets/icons/files/dark/folders/folder-graphql.svg	2591	
apps/zgx/ui/assets/icons/files/dark/folders/folder-gray-code.svg	1000	
apps/zgx/ui/assets/icons/files/dark/folders/folder-gray-outline.svg	655	
apps/zgx/ui/assets/icons/files/dark/folders/folder-gray.svg	636	
apps/zgx/ui/assets/icons/files/dark/folders/folder-green-code.svg	1000	
apps/zgx/ui/assets/icons/files/dark/folders/folder-green-outline.svg	655	
apps/zgx/ui/assets/icons/files/dark/folders/folder-green.svg	636	
apps/zgx/ui/assets/icons/files/dark/folders/folder-helpers.svg	2685	
apps/zgx/ui/assets/icons/files/dark/folders/folder-hooks.svg	1084	
apps/zgx/ui/assets/icons/files/dark/folders/folder-i18n.svg	1174	
apps/zgx/ui/assets/icons/files/dark/folders/folder-images.svg	927	
apps/zgx/ui/assets/icons/files/dark/folders/folder-interceptors.svg	715	
apps/zgx/ui/assets/icons/files/dark/folders/folder-interfaces.svg	1600	
apps/zgx/ui/assets/icons/files/dark/folders/folder-ios.svg	1549	
apps/zgx/ui/assets/icons/files/dark/folders/folder-js.svg	3023	
apps/zgx/ui/assets/icons/files/dark/folders/folder-layout.svg	1284	
apps/zgx/ui/assets/icons/files/dark/folders/folder-lock.svg	1717	
apps/zgx/ui/assets/icons/files/dark/folders/folder-mail.svg	901	
apps/zgx/ui/assets/icons/files/dark/folders/folder-maven.svg	3391	
apps/zgx/ui/assets/icons/files/dark/folders/folder-middleware.svg	1429	
apps/zgx/ui/assets/icons/files/dark/folders/folder-models.svg	1600	
apps/zgx/ui/assets/icons/files/dark/folders/folder-modules.svg	1481	
apps/zgx/ui/assets/icons/files/dark/folders/folder-mongo.svg	1198	
apps/zgx/ui/assets/icons/files/dark/folders/folder-netlify.svg	1882	
apps/zgx/ui/assets/icons/files/dark/folders/folder-next.svg	2023	
apps/zgx/ui/assets/icons/files/dark/folders/folder-nginx.svg	1956	
apps/zgx/ui/assets/icons/files/dark/folders/folder-node-modules.svg	3083	
apps/zgx/ui/assets/icons/files/dark/folders/folder-orange-code.svg	1000	
apps/zgx/ui/assets/icons/files/dark/folders/folder-orange-outline.svg	655	
apps/zgx/ui/assets/icons/files/dark/folders/folder-orange.svg	636	
apps/zgx/ui/assets/icons/files/dark/folders/folder-pink-code.svg	1000	
apps/zgx/ui/assets/icons/files/dark/folders/folder-pink-outline.svg	654	
apps/zgx/ui/assets/icons/files/dark/folders/folder-pink.svg	636	
apps/zgx/ui/assets/icons/files/dark/folders/folder-pipes.svg	1220	
apps/zgx/ui/assets/icons/files/dark/folders/folder-prisma.svg	1133	
apps/zgx/ui/assets/icons/files/dark/folders/folder-providers.svg	1637	
apps/zgx/ui/assets/icons/files/dark/folders/folder-purple-code.svg	1000	
apps/zgx/ui/assets/icons/files/dark/folders/folder-purple-outline.svg	655	
apps/zgx/ui/assets/icons/files/dark/folders/folder-purple.svg	636	
apps/zgx/ui/assets/icons/files/dark/folders/folder-react.svg	1644	
apps/zgx/ui/assets/icons/files/dark/folders/folder-red-code.svg	1000	
apps/zgx/ui/assets/icons/files/dark/folders/folder-red-outline.svg	655	
apps/zgx/ui/assets/icons/files/dark/folders/folder-red.svg	636	
apps/zgx/ui/assets/icons/files/dark/folders/folder-redis.svg	107092	
apps/zgx/ui/assets/icons/files/dark/folders/folder-reducer.svg	2691	
apps/zgx/ui/assets/icons/files/dark/folders/folder-router.svg	983	
apps/zgx/ui/assets/icons/files/dark/folders/folder-sass.svg	5933	
apps/zgx/ui/assets/icons/files/dark/folders/folder-selector.svg	2691	
apps/zgx/ui/assets/icons/files/dark/folders/folder-services.svg	1637	
apps/zgx/ui/assets/icons/files/dark/folders/folder-shared.svg	2094	
apps/zgx/ui/assets/icons/files/dark/folders/folder-sky-code.svg	1000	
apps/zgx/ui/assets/icons/files/dark/folders/folder-sky-outline.svg	655	
apps/zgx/ui/assets/icons/files/dark/folders/folder-sky.svg	636	
apps/zgx/ui/assets/icons/files/dark/folders/folder-supabase.svg	1614	
apps/zgx/ui/assets/icons/files/dark/folders/folder-target.svg	1396	
apps/zgx/ui/assets/icons/files/dark/folders/folder-tauri.svg	2308	
apps/zgx/ui/assets/icons/files/dark/folders/folder-tina.svg	1731	
apps/zgx/ui/assets/icons/files/dark/folders/folder-utils.svg	1576	
apps/zgx/ui/assets/icons/files/dark/folders/folder-vercel.svg	649	
apps/zgx/ui/assets/icons/files/dark/folders/folder-vscode.svg	5051	
apps/zgx/ui/assets/icons/files/dark/folders/folder-yellow-code.svg	1000	
apps/zgx/ui/assets/icons/files/dark/folders/folder-yellow-outline.svg	655	
apps/zgx/ui/assets/icons/files/dark/folders/folder-yellow.svg	636	
apps/zgx/ui/assets/icons/files/dark/folders/folder-zed.svg	1404	
apps/zgx/ui/assets/icons/files/dark/folders/folder.svg	392	
apps/zgx/ui/assets/icons/files/light/files/angular-component.svg	403	
apps/zgx/ui/assets/icons/files/light/files/angular-directive.svg	407	
apps/zgx/ui/assets/icons/files/light/files/angular-guard.svg	407	
apps/zgx/ui/assets/icons/files/light/files/angular-module.svg	407	
apps/zgx/ui/assets/icons/files/light/files/angular-pipe.svg	407	
apps/zgx/ui/assets/icons/files/light/files/angular-service.svg	403	
apps/zgx/ui/assets/icons/files/light/files/angular.svg	403	
apps/zgx/ui/assets/icons/files/light/files/animate.svg	3214	
apps/zgx/ui/assets/icons/files/light/files/astro.svg	2422	
apps/zgx/ui/assets/icons/files/light/files/audio.svg	424	
apps/zgx/ui/assets/icons/files/light/files/babel.svg	1892	
apps/zgx/ui/assets/icons/files/light/files/biome.svg	387	
apps/zgx/ui/assets/icons/files/light/files/brackets-blue.svg	1490	
apps/zgx/ui/assets/icons/files/light/files/brackets-gray.svg	1490	
apps/zgx/ui/assets/icons/files/light/files/brackets-green.svg	1490	
apps/zgx/ui/assets/icons/files/light/files/brackets-orange.svg	1490	
apps/zgx/ui/assets/icons/files/light/files/brackets-pink.svg	1490	
apps/zgx/ui/assets/icons/files/light/files/brackets-purple.svg	1490	
apps/zgx/ui/assets/icons/files/light/files/brackets-red.svg	1490	
apps/zgx/ui/assets/icons/files/light/files/brackets-sky.svg	1490	
apps/zgx/ui/assets/icons/files/light/files/brackets-yellow.svg	1490	
apps/zgx/ui/assets/icons/files/light/files/browserslist.svg	3204	
apps/zgx/ui/assets/icons/files/light/files/bruno.svg	3900	
apps/zgx/ui/assets/icons/files/light/files/bun.svg	9098	
apps/zgx/ui/assets/icons/files/light/files/c.svg	1492	
apps/zgx/ui/assets/icons/files/light/files/caddy.svg	4003	
apps/zgx/ui/assets/icons/files/light/files/capacitor.svg	442	
apps/zgx/ui/assets/icons/files/light/files/clapper.svg	482	
apps/zgx/ui/assets/icons/files/light/files/claude.svg	9517	
apps/zgx/ui/assets/icons/files/light/files/clojure.svg	2642	
apps/zgx/ui/assets/icons/files/light/files/cloudflare-workers.svg	1517	
apps/zgx/ui/assets/icons/files/light/files/cmake.svg	356	
apps/zgx/ui/assets/icons/files/light/files/code-blue.svg	502	
apps/zgx/ui/assets/icons/files/light/files/code-gray.svg	502	
apps/zgx/ui/assets/icons/files/light/files/code-green.svg	502	
apps/zgx/ui/assets/icons/files/light/files/code-orange.svg	496	
apps/zgx/ui/assets/icons/files/light/files/code-pink.svg	502	
apps/zgx/ui/assets/icons/files/light/files/code-purple.svg	502	
apps/zgx/ui/assets/icons/files/light/files/code-red.svg	496	
apps/zgx/ui/assets/icons/files/light/files/code-sky.svg	502	
apps/zgx/ui/assets/icons/files/light/files/code-yellow.svg	496	
apps/zgx/ui/assets/icons/files/light/files/coffeescript.svg	782	
apps/zgx/ui/assets/icons/files/light/files/coldfusion.svg	2058	
apps/zgx/ui/assets/icons/files/light/files/compressed.svg	1003	
apps/zgx/ui/assets/icons/files/light/files/contentlayer.svg	2708	
apps/zgx/ui/assets/icons/files/light/files/cplus.svg	1908	
apps/zgx/ui/assets/icons/files/light/files/crystal.svg	300	
apps/zgx/ui/assets/icons/files/light/files/csharp.svg	1771	
apps/zgx/ui/assets/icons/files/light/files/csv.svg	6308	
apps/zgx/ui/assets/icons/files/light/files/cucumber.svg	4132	
apps/zgx/ui/assets/icons/files/light/files/cuda.svg	1397	
apps/zgx/ui/assets/icons/files/light/files/cursor.svg	794	
apps/zgx/ui/assets/icons/files/light/files/cypress.svg	1631	
apps/zgx/ui/assets/icons/files/light/files/dart.svg	843	
apps/zgx/ui/assets/icons/files/light/files/database.svg	4865	
apps/zgx/ui/assets/icons/files/light/files/deno.svg	2026	
apps/zgx/ui/assets/icons/files/light/files/docker-green.svg	5200	
apps/zgx/ui/assets/icons/files/light/files/docker-orange.svg	5200	
apps/zgx/ui/assets/icons/files/light/files/docker-pink.svg	5199	
apps/zgx/ui/assets/icons/files/light/files/docker-purple.svg	5200	
apps/zgx/ui/assets/icons/files/light/files/docker-red.svg	5198	
apps/zgx/ui/assets/icons/files/light/files/docker-yellow.svg	5201	
apps/zgx/ui/assets/icons/files/light/files/docker.svg	3562	
apps/zgx/ui/assets/icons/files/light/files/document.svg	437	
apps/zgx/ui/assets/icons/files/light/files/docusaurus.svg	19660	
apps/zgx/ui/assets/icons/files/light/files/drawio.svg	539	
apps/zgx/ui/assets/icons/files/light/files/drizzle.svg	1166	
apps/zgx/ui/assets/icons/files/light/files/dts.svg	2901	
apps/zgx/ui/assets/icons/files/light/files/dune.svg	1007	
apps/zgx/ui/assets/icons/files/light/files/earthfile.svg	3322	
apps/zgx/ui/assets/icons/files/light/files/editorconfig.svg	8957	
apps/zgx/ui/assets/icons/files/light/files/elixir.svg	779	
apps/zgx/ui/assets/icons/files/light/files/erlang.svg	839	
apps/zgx/ui/assets/icons/files/light/files/eslint.svg	1523	
apps/zgx/ui/assets/icons/files/light/files/exe.svg	1328	
apps/zgx/ui/assets/icons/files/light/files/expressive-code.svg	48148	
apps/zgx/ui/assets/icons/files/light/files/firebase.svg	1370	
apps/zgx/ui/assets/icons/files/light/files/font.svg	3714	
apps/zgx/ui/assets/icons/files/light/files/fortran.svg	2626	
apps/zgx/ui/assets/icons/files/light/files/fresh.svg	3034	
apps/zgx/ui/assets/icons/files/light/files/fsharp.svg	646	
apps/zgx/ui/assets/icons/files/light/files/func.svg	800	
apps/zgx/ui/assets/icons/files/light/files/gatsby.svg	832	
apps/zgx/ui/assets/icons/files/light/files/gdextension.svg	1366	
apps/zgx/ui/assets/icons/files/light/files/gdignore.svg	1366	
apps/zgx/ui/assets/icons/files/light/files/gdproject.svg	1366	
apps/zgx/ui/assets/icons/files/light/files/gdscript.svg	1366	
apps/zgx/ui/assets/icons/files/light/files/gdshader.svg	1366	
apps/zgx/ui/assets/icons/files/light/files/gear.svg	1168	
apps/zgx/ui/assets/icons/files/light/files/gif.svg	1291	
apps/zgx/ui/assets/icons/files/light/files/git.svg	1119	
apps/zgx/ui/assets/icons/files/light/files/github.svg	1407	
apps/zgx/ui/assets/icons/files/light/files/gitlab.svg	1933	
apps/zgx/ui/assets/icons/files/light/files/gleam.svg	5299	
apps/zgx/ui/assets/icons/files/light/files/globe.svg	668	
apps/zgx/ui/assets/icons/files/light/files/go-green.svg	3198	
apps/zgx/ui/assets/icons/files/light/files/go-orange.svg	3198	
apps/zgx/ui/assets/icons/files/light/files/go-pink.svg	3198	
apps/zgx/ui/assets/icons/files/light/files/go-purple.svg	3198	
apps/zgx/ui/assets/icons/files/light/files/go-red.svg	3198	
apps/zgx/ui/assets/icons/files/light/files/go-yellow.svg	3198	
apps/zgx/ui/assets/icons/files/light/files/go.svg	3223	
apps/zgx/ui/assets/icons/files/light/files/gradle.svg	3215	
apps/zgx/ui/assets/icons/files/light/files/graphql.svg	2102	
apps/zgx/ui/assets/icons/files/light/files/gulp.svg	543	
apps/zgx/ui/assets/icons/files/light/files/h.svg	694	
apps/zgx/ui/assets/icons/files/light/files/haml.svg	2899	
apps/zgx/ui/assets/icons/files/light/files/haskell.svg	487	
apps/zgx/ui/assets/icons/files/light/files/http.svg	1942	
apps/zgx/ui/assets/icons/files/light/files/hugo.svg	62148	
apps/zgx/ui/assets/icons/files/light/files/i18n.svg	674	
apps/zgx/ui/assets/icons/files/light/files/ignore.svg	1036	
apps/zgx/ui/assets/icons/files/light/files/illustrator.svg	847	
apps/zgx/ui/assets/icons/files/light/files/image.svg	403	
apps/zgx/ui/assets/icons/files/light/files/ionic.svg	1216	
apps/zgx/ui/assets/icons/files/light/files/java.svg	835	
apps/zgx/ui/assets/icons/files/light/files/jenkins.svg	22368	
apps/zgx/ui/assets/icons/files/light/files/jest.svg	3915	
apps/zgx/ui/assets/icons/files/light/files/js-test.svg	2518	
apps/zgx/ui/assets/icons/files/light/files/js.svg	2518	
apps/zgx/ui/assets/icons/files/light/files/julia-markdown.svg	721	
apps/zgx/ui/assets/icons/files/light/files/julia.svg	789	
apps/zgx/ui/assets/icons/files/light/files/keystatic.svg	469	
apps/zgx/ui/assets/icons/files/light/files/knip.svg	3192	
apps/zgx/ui/assets/icons/files/light/files/kotlin.svg	234	
apps/zgx/ui/assets/icons/files/light/files/kubb.svg	90663	
apps/zgx/ui/assets/icons/files/light/files/laravel.svg	3156	
apps/zgx/ui/assets/icons/files/light/files/license.svg	808	
apps/zgx/ui/assets/icons/files/light/files/link.svg	1051	
apps/zgx/ui/assets/icons/files/light/files/liquid.svg	324	
apps/zgx/ui/assets/icons/files/light/files/lock.svg	1150	
apps/zgx/ui/assets/icons/files/light/files/lua.svg	780	
apps/zgx/ui/assets/icons/files/light/files/luau.svg	770	
apps/zgx/ui/assets/icons/files/light/files/lunaria.svg	5360	
apps/zgx/ui/assets/icons/files/light/files/markdoc.svg	849	
apps/zgx/ui/assets/icons/files/light/files/markdown.svg	330	
apps/zgx/ui/assets/icons/files/light/files/maven.svg	2925	
apps/zgx/ui/assets/icons/files/light/files/mdx.svg	362	
apps/zgx/ui/assets/icons/files/light/files/minecraft.svg	561	
apps/zgx/ui/assets/icons/files/light/files/mongo.svg	715	
apps/zgx/ui/assets/icons/files/light/files/nest-controller.svg	12523	
apps/zgx/ui/assets/icons/files/light/files/nest-decorator.svg	12523	
apps/zgx/ui/assets/icons/files/light/files/nest-guard.svg	12523	
apps/zgx/ui/assets/icons/files/light/files/nest-middleware.svg	12523	
apps/zgx/ui/assets/icons/files/light/files/nest-service.svg	12523	
apps/zgx/ui/assets/icons/files/light/files/nest.svg	12523	
apps/zgx/ui/assets/icons/files/light/files/netlify.svg	1468	
apps/zgx/ui/assets/icons/files/light/files/next.svg	730	
apps/zgx/ui/assets/icons/files/light/files/nim.svg	1207	
apps/zgx/ui/assets/icons/files/light/files/nix.svg	1061	
apps/zgx/ui/assets/icons/files/light/files/node.svg	2446	
apps/zgx/ui/assets/icons/files/light/files/nodemon.svg	2116	
apps/zgx/ui/assets/icons/files/light/files/notebook.svg	359	
apps/zgx/ui/assets/icons/files/light/files/npm.svg	621	
apps/zgx/ui/assets/icons/files/light/files/nunjucks.svg	570	
apps/zgx/ui/assets/icons/files/light/files/nuxt.svg	1224	
apps/zgx/ui/assets/icons/files/light/files/nx.svg	2729	
apps/zgx/ui/assets/icons/files/light/files/ocaml.svg	4456	
apps/zgx/ui/assets/icons/files/light/files/orval.svg	12399	
apps/zgx/ui/assets/icons/files/light/files/oxc.svg	1145	
apps/zgx/ui/assets/icons/files/light/files/panda.svg	2020	
apps/zgx/ui/assets/icons/files/light/files/patch.svg	1738	
apps/zgx/ui/assets/icons/files/light/files/pdf.svg	7623	
apps/zgx/ui/assets/icons/files/light/files/perl.svg	4711	
apps/zgx/ui/assets/icons/files/light/files/photoshop.svg	1318	
apps/zgx/ui/assets/icons/files/light/files/php.svg	2874	
apps/zgx/ui/assets/icons/files/light/files/pkl.svg	3520	
apps/zgx/ui/assets/icons/files/light/files/pnpm.svg	1915	
apps/zgx/ui/assets/icons/files/light/files/postcss.svg	842	
apps/zgx/ui/assets/icons/files/light/files/prettier.svg	5215	
apps/zgx/ui/assets/icons/files/light/files/prisma.svg	641	
apps/zgx/ui/assets/icons/files/light/files/proto.svg	1325	
apps/zgx/ui/assets/icons/files/light/files/pug.svg	9882	
apps/zgx/ui/assets/icons/files/light/files/pulumi.svg	2760	
apps/zgx/ui/assets/icons/files/light/files/puppeteer.svg	13786	
apps/zgx/ui/assets/icons/files/light/files/puzzle.svg	962	
apps/zgx/ui/assets/icons/files/light/files/python.svg	1678	
apps/zgx/ui/assets/icons/files/light/files/r.svg	1263	
apps/zgx/ui/assets/icons/files/light/files/razor.svg	1303	
apps/zgx/ui/assets/icons/files/light/files/react-test.svg	1004	
apps/zgx/ui/assets/icons/files/light/files/react-ts.svg	956	
apps/zgx/ui/assets/icons/files/light/files/react.svg	956	
apps/zgx/ui/assets/icons/files/light/files/redux-actions.svg	2169	
apps/zgx/ui/assets/icons/files/light/files/redux-effects.svg	2169	
apps/zgx/ui/assets/icons/files/light/files/redux-facade.svg	2169	
apps/zgx/ui/assets/icons/files/light/files/redux-reducer.svg	2169	
apps/zgx/ui/assets/icons/files/light/files/redux-selector.svg	2169	
apps/zgx/ui/assets/icons/files/light/files/rescript-interface.svg	2380	
apps/zgx/ui/assets/icons/files/light/files/rescript.svg	1821	
apps/zgx/ui/assets/icons/files/light/files/resource.svg	629	
apps/zgx/ui/assets/icons/files/light/files/robot.svg	1326	
apps/zgx/ui/assets/icons/files/light/files/rolldown.svg	549	
apps/zgx/ui/assets/icons/files/light/files/rome.svg	2270	
apps/zgx/ui/assets/icons/files/light/files/rsbuild.svg	68569	
apps/zgx/ui/assets/icons/files/light/files/rslib.svg	141111	
apps/zgx/ui/assets/icons/files/light/files/rspack.svg	92069	
apps/zgx/ui/assets/icons/files/light/files/ruby.svg	1284	
apps/zgx/ui/assets/icons/files/light/files/rust.svg	9930	
apps/zgx/ui/assets/icons/files/light/files/sanity.svg	828	
apps/zgx/ui/assets/icons/files/light/files/sass.svg	5436	
apps/zgx/ui/assets/icons/files/light/files/sbt.svg	578	
apps/zgx/ui/assets/icons/files/light/files/scala.svg	1993	
apps/zgx/ui/assets/icons/files/light/files/severless.svg	467	
apps/zgx/ui/assets/icons/files/light/files/shadcn.svg	331	
apps/zgx/ui/assets/icons/files/light/files/shell.svg	342	
apps/zgx/ui/assets/icons/files/light/files/slint.svg	865	
apps/zgx/ui/assets/icons/files/light/files/solidity.svg	1064	
apps/zgx/ui/assets/icons/files/light/files/statamic-antlers.svg	1494	
apps/zgx/ui/assets/icons/files/light/files/storybook.svg	1993	
apps/zgx/ui/assets/icons/files/light/files/stylelint.svg	2379	
apps/zgx/ui/assets/icons/files/light/files/stylus.svg	698	
apps/zgx/ui/assets/icons/files/light/files/supabase.svg	1132	
apps/zgx/ui/assets/icons/files/light/files/svelte-service.svg	16727	
apps/zgx/ui/assets/icons/files/light/files/svelte-ts.svg	14726	
apps/zgx/ui/assets/icons/files/light/files/svelte.svg	14674	
apps/zgx/ui/assets/icons/files/light/files/svg.svg	438	
apps/zgx/ui/assets/icons/files/light/files/svx.svg	362	
apps/zgx/ui/assets/icons/files/light/files/swc.svg	3077	
apps/zgx/ui/assets/icons/files/light/files/swift.svg	1624	
apps/zgx/ui/assets/icons/files/light/files/tailwind.svg	916	
apps/zgx/ui/assets/icons/files/light/files/taskfile.svg	388	
apps/zgx/ui/assets/icons/files/light/files/tauri.svg	1875	
apps/zgx/ui/assets/icons/files/light/files/terraform.svg	358	
apps/zgx/ui/assets/icons/files/light/files/tex.svg	644	
apps/zgx/ui/assets/icons/files/light/files/text.svg	297	
apps/zgx/ui/assets/icons/files/light/files/ts-test.svg	1977	
apps/zgx/ui/assets/icons/files/light/files/ts-types.svg	1977	
apps/zgx/ui/assets/icons/files/light/files/ts.svg	1977	
apps/zgx/ui/assets/icons/files/light/files/tsconfig.svg	2269	
apps/zgx/ui/assets/icons/files/light/files/turborepo.svg	1229	
apps/zgx/ui/assets/icons/files/light/files/twig.svg	1078	
apps/zgx/ui/assets/icons/files/light/files/typst.svg	344	
apps/zgx/ui/assets/icons/files/light/files/unocss.svg	1031	
apps/zgx/ui/assets/icons/files/light/files/uv.svg	473	
apps/zgx/ui/assets/icons/files/light/files/v.svg	1368	
apps/zgx/ui/assets/icons/files/light/files/vanilla-extract.svg	6630	
apps/zgx/ui/assets/icons/files/light/files/vercel.svg	155	
apps/zgx/ui/assets/icons/files/light/files/video.svg	490	
apps/zgx/ui/assets/icons/files/light/files/visual-studio.svg	2980	
apps/zgx/ui/assets/icons/files/light/files/vite.svg	711	
apps/zgx/ui/assets/icons/files/light/files/vitest.svg	516	
apps/zgx/ui/assets/icons/files/light/files/vue.svg	314	
apps/zgx/ui/assets/icons/files/light/files/webgpu.svg	396	
apps/zgx/ui/assets/icons/files/light/files/webpack.svg	2661	
apps/zgx/ui/assets/icons/files/light/files/xml.svg	704	
apps/zgx/ui/assets/icons/files/light/files/yaml.svg	255	
apps/zgx/ui/assets/icons/files/light/files/yarn.svg	8511	
apps/zgx/ui/assets/icons/files/light/files/yummacss.svg	874	
apps/zgx/ui/assets/icons/files/light/files/zig.svg	368	
apps/zgx/ui/assets/icons/files/light/folders/folder-actions.svg	2691	
apps/zgx/ui/assets/icons/files/light/folders/folder-android.svg	6278	
apps/zgx/ui/assets/icons/files/light/folders/folder-angular.svg	846	
apps/zgx/ui/assets/icons/files/light/folders/folder-app.svg	1401	
apps/zgx/ui/assets/icons/files/light/folders/folder-assets.svg	1260	
apps/zgx/ui/assets/icons/files/light/folders/folder-aws.svg	2814	
apps/zgx/ui/assets/icons/files/light/folders/folder-azure.svg	1316	
apps/zgx/ui/assets/icons/files/light/folders/folder-blue-code.svg	1000	
apps/zgx/ui/assets/icons/files/light/folders/folder-blue-outline.svg	655	
apps/zgx/ui/assets/icons/files/light/folders/folder-blue.svg	636	
apps/zgx/ui/assets/icons/files/light/folders/folder-bruno.svg	4242	
apps/zgx/ui/assets/icons/files/light/folders/folder-build.svg	1273	
apps/zgx/ui/assets/icons/files/light/folders/folder-changeset.svg	1350	
apps/zgx/ui/assets/icons/files/light/folders/folder-claude.svg	10095	
apps/zgx/ui/assets/icons/files/light/folders/folder-config.svg	1637	
apps/zgx/ui/assets/icons/files/light/folders/folder-constants.svg	784	
apps/zgx/ui/assets/icons/files/light/folders/folder-context.svg	778	
apps/zgx/ui/assets/icons/files/light/folders/folder-core.svg	3832	
apps/zgx/ui/assets/icons/files/light/folders/folder-cursor.svg	1247	
apps/zgx/ui/assets/icons/files/light/folders/folder-cypress.svg	4612	
apps/zgx/ui/assets/icons/files/light/folders/folder-database.svg	1533	
apps/zgx/ui/assets/icons/files/light/folders/folder-docker.svg	4053	
apps/zgx/ui/assets/icons/files/light/folders/folder-documents.svg	1090	
apps/zgx/ui/assets/icons/files/light/folders/folder-drizzle.svg	1612	
apps/zgx/ui/assets/icons/files/light/folders/folder-effects.svg	2691	
apps/zgx/ui/assets/icons/files/light/folders/folder-expo.svg	1278	
apps/zgx/ui/assets/icons/files/light/folders/folder-facade.svg	2691	
apps/zgx/ui/assets/icons/files/light/folders/folder-firebase.svg	1822	
apps/zgx/ui/assets/icons/files/light/folders/folder-fonts.svg	4414	
apps/zgx/ui/assets/icons/files/light/folders/folder-github.svg	1865	
apps/zgx/ui/assets/icons/files/light/folders/folder-gitlab.svg	2426	
apps/zgx/ui/assets/icons/files/light/folders/folder-globe.svg	1145	
apps/zgx/ui/assets/icons/files/light/folders/folder-godot.svg	1580	
apps/zgx/ui/assets/icons/files/light/folders/folder-gradle.svg	3664	
apps/zgx/ui/assets/icons/files/light/folders/folder-graphql.svg	2591	
apps/zgx/ui/assets/icons/files/light/folders/folder-gray-code.svg	1000	
apps/zgx/ui/assets/icons/files/light/folders/folder-gray-outline.svg	655	
apps/zgx/ui/assets/icons/files/light/folders/folder-gray.svg	636	
apps/zgx/ui/assets/icons/files/light/folders/folder-green-code.svg	1000	
apps/zgx/ui/assets/icons/files/light/folders/folder-green-outline.svg	655	
apps/zgx/ui/assets/icons/files/light/folders/folder-green.svg	636	
apps/zgx/ui/assets/icons/files/light/folders/folder-helpers.svg	2685	
apps/zgx/ui/assets/icons/files/light/folders/folder-hooks.svg	1084	
apps/zgx/ui/assets/icons/files/light/folders/folder-i18n.svg	1174	
apps/zgx/ui/assets/icons/files/light/folders/folder-images.svg	927	
apps/zgx/ui/assets/icons/files/light/folders/folder-interceptors.svg	715	
apps/zgx/ui/assets/icons/files/light/folders/folder-interfaces.svg	1600	
apps/zgx/ui/assets/icons/files/light/folders/folder-ios.svg	1549	
apps/zgx/ui/assets/icons/files/light/folders/folder-js.svg	3023	
apps/zgx/ui/assets/icons/files/light/folders/folder-layout.svg	1284	
apps/zgx/ui/assets/icons/files/light/folders/folder-lock.svg	1717	
apps/zgx/ui/assets/icons/files/light/folders/folder-mail.svg	901	
apps/zgx/ui/assets/icons/files/light/folders/folder-maven.svg	3391	
apps/zgx/ui/assets/icons/files/light/folders/folder-middleware.svg	1429	
apps/zgx/ui/assets/icons/files/light/folders/folder-models.svg	1600	
apps/zgx/ui/assets/icons/files/light/folders/folder-modules.svg	1481	
apps/zgx/ui/assets/icons/files/light/folders/folder-mongo.svg	1198	
apps/zgx/ui/assets/icons/files/light/folders/folder-netlify.svg	1882	
apps/zgx/ui/assets/icons/files/light/folders/folder-next.svg	2023	
apps/zgx/ui/assets/icons/files/light/folders/folder-nginx.svg	1956	
apps/zgx/ui/assets/icons/files/light/folders/folder-node-modules.svg	3083	
apps/zgx/ui/assets/icons/files/light/folders/folder-orange-code.svg	1000	
apps/zgx/ui/assets/icons/files/light/folders/folder-orange-outline.svg	655	
apps/zgx/ui/assets/icons/files/light/folders/folder-orange.svg	636	
apps/zgx/ui/assets/icons/files/light/folders/folder-pink-code.svg	1000	
apps/zgx/ui/assets/icons/files/light/folders/folder-pink-outline.svg	654	
apps/zgx/ui/assets/icons/files/light/folders/folder-pink.svg	636	
apps/zgx/ui/assets/icons/files/light/folders/folder-pipes.svg	1220	
apps/zgx/ui/assets/icons/files/light/folders/folder-prisma.svg	1133	
apps/zgx/ui/assets/icons/files/light/folders/folder-providers.svg	1637	
apps/zgx/ui/assets/icons/files/light/folders/folder-purple-code.svg	1000	
apps/zgx/ui/assets/icons/files/light/folders/folder-purple-outline.svg	655	
apps/zgx/ui/assets/icons/files/light/folders/folder-purple.svg	636	
apps/zgx/ui/assets/icons/files/light/folders/folder-react.svg	1644	
apps/zgx/ui/assets/icons/files/light/folders/folder-red-code.svg	1000	
apps/zgx/ui/assets/icons/files/light/folders/folder-red-outline.svg	655	
apps/zgx/ui/assets/icons/files/light/folders/folder-red.svg	636	
apps/zgx/ui/assets/icons/files/light/folders/folder-redis.svg	107092	
apps/zgx/ui/assets/icons/files/light/folders/folder-reducer.svg	2691	
apps/zgx/ui/assets/icons/files/light/folders/folder-router.svg	983	
apps/zgx/ui/assets/icons/files/light/folders/folder-sass.svg	5933	
apps/zgx/ui/assets/icons/files/light/folders/folder-selector.svg	2691	
apps/zgx/ui/assets/icons/files/light/folders/folder-services.svg	1637	
apps/zgx/ui/assets/icons/files/light/folders/folder-shared.svg	2094	
apps/zgx/ui/assets/icons/files/light/folders/folder-sky-code.svg	1000	
apps/zgx/ui/assets/icons/files/light/folders/folder-sky-outline.svg	655	
apps/zgx/ui/assets/icons/files/light/folders/folder-sky.svg	636	
apps/zgx/ui/assets/icons/files/light/folders/folder-supabase.svg	1614	
apps/zgx/ui/assets/icons/files/light/folders/folder-target.svg	1396	
apps/zgx/ui/assets/icons/files/light/folders/folder-tauri.svg	2308	
apps/zgx/ui/assets/icons/files/light/folders/folder-tina.svg	1731	
apps/zgx/ui/assets/icons/files/light/folders/folder-utils.svg	1576	
apps/zgx/ui/assets/icons/files/light/folders/folder-vercel.svg	649	
apps/zgx/ui/assets/icons/files/light/folders/folder-vscode.svg	5051	
apps/zgx/ui/assets/icons/files/light/folders/folder-yellow-code.svg	1000	
apps/zgx/ui/assets/icons/files/light/folders/folder-yellow-outline.svg	655	
apps/zgx/ui/assets/icons/files/light/folders/folder-yellow.svg	636	
apps/zgx/ui/assets/icons/files/light/folders/folder-zed.svg	1404	
apps/zgx/ui/assets/icons/files/light/folders/folder.svg	392	
apps/zgx/ui/assets/icons/github-mark.svg	670	
apps/zgx/ui/assets/icons/grok-mark.svg	971	
apps/zgx/ui/assets/icons/hermes-mark.svg	19769	
apps/zgx/ui/assets/icons/mcp/README.md	223	
apps/zgx/ui/assets/icons/mcp/atlassian.svg	359	
apps/zgx/ui/assets/icons/mcp/cloudflare.svg	1158	
apps/zgx/ui/assets/icons/mcp/linear.svg	437	
apps/zgx/ui/assets/icons/mcp/notion.svg	962	
apps/zgx/ui/assets/icons/mcp/posthog.svg	979	
apps/zgx/ui/assets/icons/mcp/sentry.svg	670	
apps/zgx/ui/assets/icons/mcp/stripe.svg	572	
apps/zgx/ui/assets/icons/mcp/supabase.svg	285	
apps/zgx/ui/assets/icons/mcp/vercel.svg	125	
apps/zgx/ui/assets/icons/moondream-mark.svg	28719	
apps/zgx/ui/assets/icons/muse-mark.svg	1567	
apps/zgx/ui/assets/icons/nvidia-mark.svg	947	
apps/zgx/ui/assets/icons/omp-mark.svg	247	
apps/zgx/ui/assets/icons/openai-mark.svg	2397	
apps/zgx/ui/assets/icons/opencode-mark-dark.svg	175	
apps/zgx/ui/assets/icons/pi-mark.svg	334	
apps/zgx/ui/assets/icons/provider-anthropic.svg	273	
apps/zgx/ui/assets/icons/provider-deepseek.svg	2095	
apps/zgx/ui/assets/icons/provider-gemini.svg	559	
apps/zgx/ui/assets/icons/provider-openai.svg	1615	
apps/zgx/ui/assets/icons/provider-openrouter.svg	286	
apps/zgx/ui/assets/icons/provider-xai.svg	282	
apps/zgx/ui/assets/icons/registry/amp-acp.svg	650	
apps/zgx/ui/assets/icons/registry/auggie.svg	2063	
apps/zgx/ui/assets/icons/registry/cline.svg	878	
apps/zgx/ui/assets/icons/registry/deepagents.svg	973	
apps/zgx/ui/assets/icons/registry/factory-droid.svg	3280	
apps/zgx/ui/assets/icons/registry/gemini.svg	410	
apps/zgx/ui/assets/icons/registry/github-copilot-cli.svg	2805	
apps/zgx/ui/assets/icons/registry/goose.svg	4864	
apps/zgx/ui/assets/icons/registry/junie.svg	360	
apps/zgx/ui/assets/icons/registry/kilo.svg	808	
apps/zgx/ui/assets/icons/registry/kimi.svg	646	
apps/zgx/ui/assets/icons/registry/mistral-vibe.svg	919	
apps/zgx/ui/assets/icons/registry/qwen-code.svg	987	
apps/zgx/ui/assets/icons/ui/access-edits.svg	2096	
apps/zgx/ui/assets/icons/ui/access-full.svg	665	
apps/zgx/ui/assets/icons/ui/access-supervised.svg	895	
apps/zgx/ui/assets/icons/ui/action-build.svg	324	
apps/zgx/ui/assets/icons/ui/action-configure.svg	405	
apps/zgx/ui/assets/icons/ui/action-debug.svg	386	
apps/zgx/ui/assets/icons/ui/action-lint.svg	326	
apps/zgx/ui/assets/icons/ui/action-play.svg	294	
apps/zgx/ui/assets/icons/ui/action-test.svg	383	
apps/zgx/ui/assets/icons/ui/alt-arrow-down.svg	208	
apps/zgx/ui/assets/icons/ui/alt-arrow-left.svg	209	
apps/zgx/ui/assets/icons/ui/alt-arrow-right-bold.svg	194	
apps/zgx/ui/assets/icons/ui/alt-arrow-right.svg	193	
apps/zgx/ui/assets/icons/ui/alt-arrow-up.svg	209	
apps/zgx/ui/assets/icons/ui/archive-minimalistic.svg	615	
apps/zgx/ui/assets/icons/ui/archive-up-minimalistic.svg	629	
apps/zgx/ui/assets/icons/ui/arrow-down.svg	230	
apps/zgx/ui/assets/icons/ui/arrow-left.svg	209	
apps/zgx/ui/assets/icons/ui/arrow-right.svg	212	
apps/zgx/ui/assets/icons/ui/arrow-up-right.svg	240	
apps/zgx/ui/assets/icons/ui/arrow-up.svg	229	
apps/zgx/ui/assets/icons/ui/bell.svg	486	
apps/zgx/ui/assets/icons/ui/bot.svg	963	
apps/zgx/ui/assets/icons/ui/bus.svg	1062	
apps/zgx/ui/assets/icons/ui/calendar.svg	339	
apps/zgx/ui/assets/icons/ui/chat-add.svg	390	
apps/zgx/ui/assets/icons/ui/chat-round-line.svg	587	
apps/zgx/ui/assets/icons/ui/check-circle.svg	234	
apps/zgx/ui/assets/icons/ui/check.svg	195	
apps/zgx/ui/assets/icons/ui/checklist.svg	313	
apps/zgx/ui/assets/icons/ui/clipboard.svg	504	
apps/zgx/ui/assets/icons/ui/clock-circle.svg	256	
apps/zgx/ui/assets/icons/ui/close-circle.svg	240	
apps/zgx/ui/assets/icons/ui/close-thin.svg	175	
apps/zgx/ui/assets/icons/ui/close.svg	188	
apps/zgx/ui/assets/icons/ui/cloud.svg	273	
apps/zgx/ui/assets/icons/ui/collapse-arrows.svg	216	
apps/zgx/ui/assets/icons/ui/command.svg	267	
apps/zgx/ui/assets/icons/ui/copy.svg	629	
apps/zgx/ui/assets/icons/ui/cursor.svg	925	
apps/zgx/ui/assets/icons/ui/danger-triangle.svg	478	
apps/zgx/ui/assets/icons/ui/document-add.svg	815	
apps/zgx/ui/assets/icons/ui/document.svg	396	
apps/zgx/ui/assets/icons/ui/donut-bitten.svg	1334	
apps/zgx/ui/assets/icons/ui/download.svg	243	
apps/zgx/ui/assets/icons/ui/drag-handle.svg	442	
apps/zgx/ui/assets/icons/ui/emoji-funny-circle.svg	818	
apps/zgx/ui/assets/icons/ui/end-call.svg	595	
apps/zgx/ui/assets/icons/ui/expand-arrows.svg	214	
apps/zgx/ui/assets/icons/ui/eye-closed.svg	305	
apps/zgx/ui/assets/icons/ui/eye.svg	293	
apps/zgx/ui/assets/icons/ui/fast-tier-bold.svg	200	
apps/zgx/ui/assets/icons/ui/fast-tier.svg	201	
apps/zgx/ui/assets/icons/ui/file-code.svg	298	
apps/zgx/ui/assets/icons/ui/file-diff.svg	361	
apps/zgx/ui/assets/icons/ui/flag.svg	531	
apps/zgx/ui/assets/icons/ui/folder-with-files.svg	689	
apps/zgx/ui/assets/icons/ui/folder.svg	272	
apps/zgx/ui/assets/icons/ui/football.svg	1769	
apps/zgx/ui/assets/icons/ui/gallery.svg	334	
apps/zgx/ui/assets/icons/ui/git-branch.svg	321	
apps/zgx/ui/assets/icons/ui/git-commit.svg	236	
apps/zgx/ui/assets/icons/ui/git-merge.svg	327	
apps/zgx/ui/assets/icons/ui/global.svg	717	
apps/zgx/ui/assets/icons/ui/grip-horizontal.svg	320	
apps/zgx/ui/assets/icons/ui/grip.svg	320	
apps/zgx/ui/assets/icons/ui/hand-shake.svg	1069	
apps/zgx/ui/assets/icons/ui/heart-angle.svg	443	
apps/zgx/ui/assets/icons/ui/inbox.svg	393	
apps/zgx/ui/assets/icons/ui/info-circle.svg	274	
apps/zgx/ui/assets/icons/ui/info-square.svg	321	
apps/zgx/ui/assets/icons/ui/keyboard.svg	812	
apps/zgx/ui/assets/icons/ui/laptop.svg	666	
apps/zgx/ui/assets/icons/ui/leaf.svg	509	
apps/zgx/ui/assets/icons/ui/lightbulb-minimalistic.svg	596	
apps/zgx/ui/assets/icons/ui/list.svg	199	
apps/zgx/ui/assets/icons/ui/lock-keyhole-unlocked.svg	542	
apps/zgx/ui/assets/icons/ui/magic-stick.svg	2055	
apps/zgx/ui/assets/icons/ui/magnifer.svg	239	
apps/zgx/ui/assets/icons/ui/map-arrow-right.svg	425	
apps/zgx/ui/assets/icons/ui/microphone-off.svg	334	
apps/zgx/ui/assets/icons/ui/microphone.svg	285	
apps/zgx/ui/assets/icons/ui/minus.svg	165	
apps/zgx/ui/assets/icons/ui/monitor.svg	419	
apps/zgx/ui/assets/icons/ui/moon.svg	1389	
apps/zgx/ui/assets/icons/ui/more-horizontal.svg	278	
apps/zgx/ui/assets/icons/ui/palette-search.svg	226	
apps/zgx/ui/assets/icons/ui/palette.svg	394	
apps/zgx/ui/assets/icons/ui/paperclip.svg	393	
apps/zgx/ui/assets/icons/ui/pen-new-square.svg	1156	
apps/zgx/ui/assets/icons/ui/pen.svg	605	
apps/zgx/ui/assets/icons/ui/phone.svg	766	
apps/zgx/ui/assets/icons/ui/pin.svg	258	
apps/zgx/ui/assets/icons/ui/plug-circle.svg	598	
apps/zgx/ui/assets/icons/ui/plus-minus.svg	184	
apps/zgx/ui/assets/icons/ui/plus.svg	196	
apps/zgx/ui/assets/icons/ui/project-default.svg	354	
apps/zgx/ui/assets/icons/ui/prompt.svg	205	
apps/zgx/ui/assets/icons/ui/pull-request-closed.svg	335	
apps/zgx/ui/assets/icons/ui/pull-request-draft.svg	522	
apps/zgx/ui/assets/icons/ui/pull-request.svg	358	
apps/zgx/ui/assets/icons/ui/refresh.svg	565	
apps/zgx/ui/assets/icons/ui/remote-server.svg	1717	
apps/zgx/ui/assets/icons/ui/restart.svg	525	
apps/zgx/ui/assets/icons/ui/return.svg	219	
apps/zgx/ui/assets/icons/ui/scissors.svg	284	
apps/zgx/ui/assets/icons/ui/search.svg	215	
apps/zgx/ui/assets/icons/ui/settings-minimalistic.svg	641	
apps/zgx/ui/assets/icons/ui/settings.svg	1677	
apps/zgx/ui/assets/icons/ui/shield-check.svg	716	
apps/zgx/ui/assets/icons/ui/side-chat.svg	426	
apps/zgx/ui/assets/icons/ui/sliders.svg	298	
apps/zgx/ui/assets/icons/ui/smartphone.svg	384	
apps/zgx/ui/assets/icons/ui/split-columns.svg	391	
apps/zgx/ui/assets/icons/ui/star-bold.svg	309	
apps/zgx/ui/assets/icons/ui/star.svg	301	
apps/zgx/ui/assets/icons/ui/status-approval.svg	408	
apps/zgx/ui/assets/icons/ui/status-done.svg	222	
apps/zgx/ui/assets/icons/ui/status-failed.svg	277	
apps/zgx/ui/assets/icons/ui/status-input.svg	370	
apps/zgx/ui/assets/icons/ui/status-woke.svg	338	
apps/zgx/ui/assets/icons/ui/status-working.svg	256	
apps/zgx/ui/assets/icons/ui/stop.svg	134	
apps/zgx/ui/assets/icons/ui/sun.svg	954	
apps/zgx/ui/assets/icons/ui/tag.svg	398	
apps/zgx/ui/assets/icons/ui/terminal.svg	400	
apps/zgx/ui/assets/icons/ui/trash-bin-minimalistic.svg	391	
apps/zgx/ui/assets/icons/ui/tuning.svg	307	
apps/zgx/ui/assets/icons/ui/up-down.svg	253	
apps/zgx/ui/assets/icons/ui/upload-minimalistic.svg	389	
apps/zgx/ui/assets/icons/ui/user-rounded.svg	245	
apps/zgx/ui/assets/icons/ui/users-group-rounded.svg	405	
apps/zgx/ui/assets/icons/ui/volume-loud.svg	595	
apps/zgx/ui/assets/icons/ui/wallet.svg	388	
apps/zgx/ui/assets/icons/ui/widget.svg	847	
apps/zgx/ui/assets/icons/ui/wifi-off.svg	459	
apps/zgx/ui/assets/icons/ui/worktree.svg	328	
apps/zgx/ui/assets/icons/ui/wrap-text.svg	564	
apps/zgx/ui/assets/icons/ui/zeron-logo.svg	453	
apps/zgx/ui/assets/icons/x-mark.svg	254	
apps/zgx/ui/assets/lead/faces.png	78250	
apps/zgx/ui/assets/lightbox/pixels.png	12978	
apps/zgx/ui/assets/lightbox/tall.png	16116	
apps/zgx/ui/assets/pictures/blink.gif	129	
apps/zgx/ui/assets/pictures/circles.png	9589	
apps/zgx/ui/assets/pictures/tiny.png	206	
apps/zgx/ui/assets/pictures/wide.png	5338	
apps/zgx/ui/auto_access_fixture.luau	2023	
apps/zgx/ui/bot_face_fixture.luau	1116	
apps/zgx/ui/boundary_fixture.luau	1001	
apps/zgx/ui/browser_fixture.luau	4457	modified
apps/zgx/ui/cargo_fixture.luau	439	modified
apps/zgx/ui/chart_fixture.luau	4590	modified
apps/zgx/ui/chat_fixture.luau	75367	modified
apps/zgx/ui/chimes_fixture.luau	579	
apps/zgx/ui/command_palette_order_fixture.luau	927	
apps/zgx/ui/composer_count_fixture.luau	1170	
apps/zgx/ui/composer_fixture.luau	1253	
apps/zgx/ui/composer_metrics_fixture.luau	1463	modified
apps/zgx/ui/composer_place_fixture.luau	4582	modified
apps/zgx/ui/composer_transition_fixture.luau	1696	
apps/zgx/ui/composer_transition_preview.luau	2014	modified
apps/zgx/ui/consent.luau	608	modified
apps/zgx/ui/consent_fixture.luau	7859	modified
apps/zgx/ui/date_picker_fixture.luau	919	
apps/zgx/ui/demo_fixture.luau	378	
apps/zgx/ui/demos/badges.luau	5452	
apps/zgx/ui/demos/checkbox.luau	3361	
apps/zgx/ui/demos/choices.luau	5380	
apps/zgx/ui/demos/code_editor.luau	13198	modified
apps/zgx/ui/demos/command_palette.luau	14454	modified
apps/zgx/ui/demos/composer.luau	28008	modified
apps/zgx/ui/demos/composer_data.luau	14955	modified
apps/zgx/ui/demos/context_menu.luau	13908	modified
apps/zgx/ui/demos/date_picker.luau	1622	
apps/zgx/ui/demos/example_add_agent.luau	1429	
apps/zgx/ui/demos/example_appearance.luau	2448	modified
apps/zgx/ui/demos/example_git_commit.luau	8811	modified
apps/zgx/ui/demos/example_git_merge.luau	6201	
apps/zgx/ui/demos/example_git_pr.luau	4968	modified
apps/zgx/ui/demos/example_git_review.luau	12312	modified
apps/zgx/ui/demos/example_kit.luau	4405	modified
apps/zgx/ui/demos/example_plugins.luau	6229	
apps/zgx/ui/demos/example_providers.luau	2110	
apps/zgx/ui/demos/example_resets.luau	1574	
apps/zgx/ui/demos/example_setup_agents.luau	4443	
apps/zgx/ui/demos/example_setup_done.luau	1991	
apps/zgx/ui/demos/example_welcome.luau	374	
apps/zgx/ui/demos/feedback.luau	2689	
apps/zgx/ui/demos/files.luau	14931	modified
apps/zgx/ui/demos/files_snapshot.luau	1797971	
apps/zgx/ui/demos/git.luau	8128	modified
apps/zgx/ui/demos/git_changes.luau	3016	
apps/zgx/ui/demos/git_parts.luau	7812	modified
apps/zgx/ui/demos/glass.luau	1613	modified
apps/zgx/ui/demos/icon_button.luau	2219	modified
apps/zgx/ui/demos/kit.luau	502	
apps/zgx/ui/demos/lightbox.luau	3564	modified
apps/zgx/ui/demos/math.luau	2209	
apps/zgx/ui/demos/menu.luau	3239	modified
apps/zgx/ui/demos/notices.luau	3703	modified
apps/zgx/ui/demos/onboarding.luau	3887	
apps/zgx/ui/demos/overlays.luau	3470	modified
apps/zgx/ui/demos/patterns.luau	217	
apps/zgx/ui/demos/primitives.luau	3586	
apps/zgx/ui/demos/private_text.luau	1552	
apps/zgx/ui/demos/providers_parts.luau	23699	modified
apps/zgx/ui/demos/reply_pictures.luau	2527	modified
apps/zgx/ui/demos/search_field.luau	1364	
apps/zgx/ui/demos/session_lanes.luau	2865	
apps/zgx/ui/demos/settings.luau	3889	
apps/zgx/ui/demos/setup_parts.luau	748	
apps/zgx/ui/demos/small_pieces.luau	875	
apps/zgx/ui/demos/structure.luau	6469	modified
apps/zgx/ui/demos/syntax.luau	5101	modified
apps/zgx/ui/demos/syntax_samples.luau	13297	modified
apps/zgx/ui/demos/syntax_tests.luau	18339	modified
apps/zgx/ui/demos/tabs.luau	1963	
apps/zgx/ui/demos/text_area.luau	2943	
apps/zgx/ui/demos/text_field.luau	2444	
apps/zgx/ui/demos/theme_library.luau	2117	modified
apps/zgx/ui/demos/toggle_button.luau	2689	modified
apps/zgx/ui/demos/transcript.luau	12523	modified
apps/zgx/ui/demos/transcript_samples.luau	12533	modified
apps/zgx/ui/dictation_fixture.luau	2120	
apps/zgx/ui/display_tools_fixture.luau	330	
apps/zgx/ui/dropdown_long_fixture.luau	2881	modified
apps/zgx/ui/ds/account_row.luau	1811	modified
apps/zgx/ui/ds/activity.luau	38082	modified
apps/zgx/ui/ds/address_line.luau	1596	modified
apps/zgx/ui/ds/agent_loader.luau	4181	
apps/zgx/ui/ds/agent_look.luau	1222	modified
apps/zgx/ui/ds/agent_mark.luau	1378	
apps/zgx/ui/ds/annotation.luau	5772	modified
apps/zgx/ui/ds/appearance_picker.luau	4980	modified
apps/zgx/ui/ds/ascii.luau	1850	
apps/zgx/ui/ds/attachment_mentions.luau	7766	modified
apps/zgx/ui/ds/avatar.luau	3331	
apps/zgx/ui/ds/badge.luau	13215	modified
apps/zgx/ui/ds/banner.luau	4451	modified
apps/zgx/ui/ds/bot_face.luau	5104	
apps/zgx/ui/ds/button.luau	4635	modified
apps/zgx/ui/ds/card_actions.luau	3549	modified
apps/zgx/ui/ds/card_scenes.luau	2198	
apps/zgx/ui/ds/card_seed.luau	1126	
apps/zgx/ui/ds/card_wall.luau	4973	modified
apps/zgx/ui/ds/chart.luau	11321	modified
apps/zgx/ui/ds/checkbox.luau	3866	modified
apps/zgx/ui/ds/choice_rows.luau	3382	modified
apps/zgx/ui/ds/code_editor.luau	81018	modified
apps/zgx/ui/ds/code_folds.luau	4822	
apps/zgx/ui/ds/code_view.luau	12427	
apps/zgx/ui/ds/command_palette.luau	50405	modified
apps/zgx/ui/ds/comment.luau	9588	modified
apps/zgx/ui/ds/composer.luau	80951	modified
apps/zgx/ui/ds/composer_ask.luau	16077	modified
apps/zgx/ui/ds/composer_atoms.luau	18534	modified
apps/zgx/ui/ds/composer_cargo.luau	19774	modified
apps/zgx/ui/ds/composer_dock.luau	52540	modified
apps/zgx/ui/ds/composer_layout.luau	6909	
apps/zgx/ui/ds/composer_mentions.luau	13579	modified
apps/zgx/ui/ds/composer_metrics.luau	5640	
apps/zgx/ui/ds/composer_motion.luau	9537	
apps/zgx/ui/ds/context_menu.luau	17602	modified
apps/zgx/ui/ds/context_usage.luau	4357	modified
apps/zgx/ui/ds/control.luau	3195	modified
apps/zgx/ui/ds/data_table.luau	2385	modified
apps/zgx/ui/ds/date_picker.luau	11569	modified
apps/zgx/ui/ds/decode.luau	4353	
apps/zgx/ui/ds/delegation.luau	7479	modified
apps/zgx/ui/ds/dialog.luau	12007	modified
apps/zgx/ui/ds/dictation.luau	879	
apps/zgx/ui/ds/dots.luau	4647	modified
apps/zgx/ui/ds/draft_text.luau	1649	
apps/zgx/ui/ds/drop_overlay.luau	743	modified
apps/zgx/ui/ds/dropdown.luau	39859	modified
apps/zgx/ui/ds/editor_menu.luau	2322	
apps/zgx/ui/ds/effects.luau	10661	
apps/zgx/ui/ds/effort_row.luau	2722	modified
apps/zgx/ui/ds/effort_slider.luau	11613	modified
apps/zgx/ui/ds/emoji_data.luau	182609	
apps/zgx/ui/ds/emoji_picker.luau	13934	modified
apps/zgx/ui/ds/empty_state.luau	2391	modified
apps/zgx/ui/ds/fade_text.luau	1092	
apps/zgx/ui/ds/field.luau	6801	modified
apps/zgx/ui/ds/file_icons.luau	1905	modified
apps/zgx/ui/ds/file_icons_map.luau	55805	
apps/zgx/ui/ds/file_tree.luau	72803	modified
apps/zgx/ui/ds/file_viewer.luau	45753	modified
apps/zgx/ui/ds/files_pane.luau	6836	modified
apps/zgx/ui/ds/findings.luau	3684	modified
apps/zgx/ui/ds/fold_button.luau	934	modified
apps/zgx/ui/ds/git.luau	35411	modified
apps/zgx/ui/ds/git_changes.luau	28184	modified
apps/zgx/ui/ds/github_block.luau	7288	modified
apps/zgx/ui/ds/glass.luau	1436	modified
apps/zgx/ui/ds/glass_tint.luau	561	
apps/zgx/ui/ds/grid.luau	1760	
apps/zgx/ui/ds/hint.luau	356	
apps/zgx/ui/ds/hover_card.luau	552	
apps/zgx/ui/ds/icon.luau	3507	modified
apps/zgx/ui/ds/icon_button.luau	3283	modified
apps/zgx/ui/ds/icon_svgs.luau	70305	
apps/zgx/ui/ds/init.luau	5806	
apps/zgx/ui/ds/inline_block.luau	4438	modified
apps/zgx/ui/ds/island.luau	901	modified
apps/zgx/ui/ds/kbd.luau	4090	modified
apps/zgx/ui/ds/layout.luau	5758	modified
apps/zgx/ui/ds/lead_portrait.luau	4705	
apps/zgx/ui/ds/lightbox.luau	41213	modified
apps/zgx/ui/ds/links.luau	4188	
apps/zgx/ui/ds/list_row.luau	1196	modified
apps/zgx/ui/ds/locale.luau	6584	
apps/zgx/ui/ds/locale_en.luau	53192	
apps/zgx/ui/ds/look.luau	2925	modified
apps/zgx/ui/ds/mark.luau	3766	modified
apps/zgx/ui/ds/markdown.luau	59547	modified
apps/zgx/ui/ds/markdown_edit.luau	6983	modified
apps/zgx/ui/ds/markdown_find.luau	6008	
apps/zgx/ui/ds/material.luau	1744	modified
apps/zgx/ui/ds/math.luau	4578	modified
apps/zgx/ui/ds/math_source.luau	9702	
apps/zgx/ui/ds/member_card.luau	15574	modified
apps/zgx/ui/ds/mention_launcher.luau	13987	modified
apps/zgx/ui/ds/mention_tokens.luau	6773	modified
apps/zgx/ui/ds/menu.luau	17123	modified
apps/zgx/ui/ds/menu_at.luau	1140	
apps/zgx/ui/ds/mermaid.luau	9661	modified
apps/zgx/ui/ds/model_picker.luau	42363	modified
apps/zgx/ui/ds/motion.luau	4985	
apps/zgx/ui/ds/onboarding.luau	7203	modified
apps/zgx/ui/ds/onboarding_frame.luau	13772	modified
apps/zgx/ui/ds/org_list.luau	4148	modified
apps/zgx/ui/ds/palette.luau	4383	
apps/zgx/ui/ds/palettes.luau	15678	modified
apps/zgx/ui/ds/panel_home.luau	24249	modified
apps/zgx/ui/ds/people.luau	5531	modified
apps/zgx/ui/ds/prefers.luau	289	
apps/zgx/ui/ds/private_text.luau	3668	modified
apps/zgx/ui/ds/progress.luau	4731	modified
apps/zgx/ui/ds/provider_card.luau	46533	modified
apps/zgx/ui/ds/quote.luau	2857	
apps/zgx/ui/ds/radio.luau	3152	modified
apps/zgx/ui/ds/rail.luau	5267	
apps/zgx/ui/ds/registry_mark.luau	1991	
apps/zgx/ui/ds/reply_picture.luau	26881	modified
apps/zgx/ui/ds/roll_text.luau	8087	
apps/zgx/ui/ds/seam.luau	1228	
apps/zgx/ui/ds/search_field.luau	1851	
apps/zgx/ui/ds/section_title.luau	613	
apps/zgx/ui/ds/segmented.luau	5590	modified
apps/zgx/ui/ds/select.luau	8830	modified
apps/zgx/ui/ds/selection_menu.luau	2464	
apps/zgx/ui/ds/session_card.luau	2719	
apps/zgx/ui/ds/session_lanes.luau	9898	modified
apps/zgx/ui/ds/session_row.luau	24764	modified
apps/zgx/ui/ds/settings.luau	26009	modified
apps/zgx/ui/ds/shortcut_recorder.luau	3657	
apps/zgx/ui/ds/sidebar.luau	134480	modified
apps/zgx/ui/ds/sidebar_icon.luau	1095	modified
apps/zgx/ui/ds/skeleton.luau	1160	modified
apps/zgx/ui/ds/slider.luau	6503	modified
apps/zgx/ui/ds/split_button.luau	4005	modified
apps/zgx/ui/ds/stat.luau	1853	modified
apps/zgx/ui/ds/status.luau	9573	modified
apps/zgx/ui/ds/step_kinds.luau	379	
apps/zgx/ui/ds/stepper.luau	3641	modified
apps/zgx/ui/ds/steps.luau	1434	
apps/zgx/ui/ds/surface.luau	2358	modified
apps/zgx/ui/ds/switch.luau	1926	modified
apps/zgx/ui/ds/syntax/code.luau	14197	
apps/zgx/ui/ds/syntax/init.luau	7392	
apps/zgx/ui/ds/syntax/lex.luau	27086	modified
apps/zgx/ui/ds/syntax/markup.luau	23112	
apps/zgx/ui/ds/tab_strip.luau	11010	modified
apps/zgx/ui/ds/tabs.luau	4826	modified
apps/zgx/ui/ds/text.luau	1583	modified
apps/zgx/ui/ds/text_area.luau	9876	modified
apps/zgx/ui/ds/text_field.luau	6582	modified
apps/zgx/ui/ds/theme_art/aloft.luau	42321	modified
apps/zgx/ui/ds/theme_art/coppice.luau	30447	modified
apps/zgx/ui/ds/theme_art/init.luau	5564	
apps/zgx/ui/ds/theme_art/obsidian.luau	28119	modified
apps/zgx/ui/ds/theme_art/parts.luau	8080	modified
apps/zgx/ui/ds/theme_swatch.luau	1601	modified
apps/zgx/ui/ds/themes/arbor-dark.json	13235	renamed
apps/zgx/ui/ds/themes/arbor-light.json	13508	renamed
apps/zgx/ui/ds/tile.luau	4278	modified
apps/zgx/ui/ds/title_bar.luau	11744	modified
apps/zgx/ui/ds/toast.luau	7962	modified
apps/zgx/ui/ds/toggle_button.luau	2823	modified
apps/zgx/ui/ds/token.luau	386	modified
apps/zgx/ui/ds/token_field.luau	3736	
apps/zgx/ui/ds/tokens.luau	15023	modified
apps/zgx/ui/ds/tool_detail.luau	33537	modified
apps/zgx/ui/ds/toolbar.luau	1617	modified
apps/zgx/ui/ds/tooltip.luau	1113	
apps/zgx/ui/ds/transcript.luau	88472	modified
apps/zgx/ui/ds/tree_line.luau	1129	
apps/zgx/ui/ds/user_message.luau	10225	modified
apps/zgx/ui/ds/visual.luau	26222	modified
apps/zgx/ui/ds/visual_ink.luau	5818	modified
apps/zgx/ui/ds/voice_wave.luau	2861	modified
apps/zgx/ui/ds/wallpaper.luau	4552	
apps/zgx/ui/ds/working.luau	3592	
apps/zgx/ui/editor_menu_fixture.luau	1480	modified
apps/zgx/ui/elapsed_fixture.luau	258	
apps/zgx/ui/engine_update_fixture.luau	607	
apps/zgx/ui/files_fixture.luau	975	
apps/zgx/ui/files_stub.luau	13141	
apps/zgx/ui/first_launch_fixture.luau	4489	
apps/zgx/ui/forward_fixture.luau	502	
apps/zgx/ui/french_clock.luau	538	
apps/zgx/ui/gallery.luau	61613	modified
apps/zgx/ui/git_changes_scroll_fixture.luau	1562	
apps/zgx/ui/git_diff_fixture.luau	1330	
apps/zgx/ui/git_fixture.luau	3709	modified
apps/zgx/ui/git_pages_fixture.luau	458	
apps/zgx/ui/github_board_fixture.luau	574	modified
apps/zgx/ui/github_capture_fixture.luau	497	
apps/zgx/ui/github_viewer_fixture.luau	1608	modified
apps/zgx/ui/hit_cover_fixture.luau	914	
apps/zgx/ui/hit_fixture.luau	896	
apps/zgx/ui/host_toasts_fixture.luau	672	
apps/zgx/ui/lanes_fixture.luau	17107	modified
apps/zgx/ui/lightbox_fixture.luau	2518	modified
apps/zgx/ui/locales/en.json	167421	modified
apps/zgx/ui/locales/fr.json	189832	modified
apps/zgx/ui/locales/zh-Hans.json	170911	modified
apps/zgx/ui/long_chat_fixture.luau	11505	
apps/zgx/ui/markdown_pictures_fixture.luau	1493	
apps/zgx/ui/markdown_stream_fixture.luau	4898	modified
apps/zgx/ui/markdown_window_fixture.luau	1158	
apps/zgx/ui/math_fixture.luau	986	
apps/zgx/ui/math_live_fixture.luau	1264	modified
apps/zgx/ui/mcp_page_fixture.luau	1570	
apps/zgx/ui/md_blocks_fixture.luau	1007	
apps/zgx/ui/mermaid_fixture.luau	3097	modified
apps/zgx/ui/onboarding_order.luau	848	
apps/zgx/ui/panel_context_fixture.luau	1615	
apps/zgx/ui/panel_fixture.luau	13335	modified
apps/zgx/ui/panel_home_fixture.luau	12183	modified
apps/zgx/ui/panel_route_fixture.luau	492	
apps/zgx/ui/parity_fixture.luau	4062	modified
apps/zgx/ui/picker_fixture.luau	2606	
apps/zgx/ui/picker_sources_fixture.luau	1846	
apps/zgx/ui/picture_aspect_fixture.luau	1286	modified
apps/zgx/ui/plugin_settings_fixture.luau	9583	modified
apps/zgx/ui/plugin_surfaces_fixture.luau	833	
apps/zgx/ui/plugins_fixture.luau	7381	modified
apps/zgx/ui/private_fixture.luau	1129	
apps/zgx/ui/provider_groups_fixture.luau	9075	modified
apps/zgx/ui/providers_fixture.luau	2954	
apps/zgx/ui/registry_stub.luau	12455	
apps/zgx/ui/reply_dictation_fixture.luau	1160	
apps/zgx/ui/reply_images_fixture.luau	1581	
apps/zgx/ui/reply_pictures_fixture.luau	6132	modified
apps/zgx/ui/reply_pictures_gallery_fixture.luau	217	
apps/zgx/ui/resets_fixture.luau	3915	modified
apps/zgx/ui/review_fixture.luau	137	
apps/zgx/ui/ring_visibility_fixture.luau	1354	
apps/zgx/ui/running_tray_fixture.luau	1017	
apps/zgx/ui/screens/bots/day.luau	3934	
apps/zgx/ui/screens/bots/form.luau	27683	modified
apps/zgx/ui/screens/bots/format.luau	5435	
apps/zgx/ui/screens/bots/init.luau	984	
apps/zgx/ui/screens/bots/memory.luau	5322	
apps/zgx/ui/screens/bots/new.luau	12832	modified
apps/zgx/ui/screens/bots/panel.luau	5334	
apps/zgx/ui/screens/bots/routines.luau	7389	
apps/zgx/ui/screens/bots/section.luau	9475	modified
apps/zgx/ui/screens/bots/side.luau	10457	modified
apps/zgx/ui/screens/chat/appshots.luau	3409	
apps/zgx/ui/screens/chat/arbor_commands.luau	2642	renamed
apps/zgx/ui/screens/chat/asks.luau	8175	
apps/zgx/ui/screens/chat/at_work.luau	3707	
apps/zgx/ui/screens/chat/carried.luau	6498	
apps/zgx/ui/screens/chat/chat_links.luau	752	modified
apps/zgx/ui/screens/chat/comments.luau	2152	modified
apps/zgx/ui/screens/chat/completions.luau	8639	modified
apps/zgx/ui/screens/chat/composer.luau	41525	modified
apps/zgx/ui/screens/chat/composer_place.luau	559	
apps/zgx/ui/screens/chat/dictation.luau	15282	
apps/zgx/ui/screens/chat/dock.luau	1805	modified
apps/zgx/ui/screens/chat/file_links.luau	7468	modified
apps/zgx/ui/screens/chat/find.luau	6099	modified
apps/zgx/ui/screens/chat/home.luau	2856	
apps/zgx/ui/screens/chat/init.luau	1105	
apps/zgx/ui/screens/chat/invocations.luau	4721	
apps/zgx/ui/screens/chat/lane_tab.luau	35934	modified
apps/zgx/ui/screens/chat/lanes.luau	11163	
apps/zgx/ui/screens/chat/lead.luau	16285	modified
apps/zgx/ui/screens/chat/lead_session.luau	18690	modified
apps/zgx/ui/screens/chat/link_chips.luau	816	
apps/zgx/ui/screens/chat/link_menu.luau	1914	modified
apps/zgx/ui/screens/chat/link_notice.luau	725	
apps/zgx/ui/screens/chat/memory.luau	3648	modified
apps/zgx/ui/screens/chat/new_task.luau	835	
apps/zgx/ui/screens/chat/outcome.luau	9309	modified
apps/zgx/ui/screens/chat/queue_age.luau	766	
apps/zgx/ui/screens/chat/quota.luau	5520	modified
apps/zgx/ui/screens/chat/reply_images.luau	5596	modified
apps/zgx/ui/screens/chat/session.luau	9051	modified
apps/zgx/ui/screens/chat/shared.luau	36617	modified
apps/zgx/ui/screens/chat/store.luau	7209	
apps/zgx/ui/screens/chat/turn_glue.luau	1467	
apps/zgx/ui/screens/chat/turn_state.luau	1132	
apps/zgx/ui/screens/chat/warm.luau	2538	
apps/zgx/ui/screens/chat/where.luau	10777	
apps/zgx/ui/screens/engine/update.luau	4422	modified
apps/zgx/ui/screens/files/api.luau	3534	
apps/zgx/ui/screens/files/comments.luau	1647	
apps/zgx/ui/screens/files/init.luau	15317	modified
apps/zgx/ui/screens/files/paths.luau	960	
apps/zgx/ui/screens/files/workspace.luau	30262	modified
apps/zgx/ui/screens/language.luau	1802	modified
apps/zgx/ui/screens/onboarding/actions.luau	1347	
apps/zgx/ui/screens/onboarding/init.luau	1417	
apps/zgx/ui/screens/onboarding/project.luau	4754	
apps/zgx/ui/screens/onboarding/providers.luau	7002	
apps/zgx/ui/screens/onboarding/state.luau	798	
apps/zgx/ui/screens/onboarding/voice.luau	6513	modified
apps/zgx/ui/screens/onboarding/welcome.luau	1654	
apps/zgx/ui/screens/panel/annotate_script.luau	26547	modified
apps/zgx/ui/screens/panel/browser.luau	42668	modified
apps/zgx/ui/screens/panel/browser_api.luau	5262	
apps/zgx/ui/screens/panel/browser_data.luau	8186	modified
apps/zgx/ui/screens/panel/browser_suggest.luau	18183	modified
apps/zgx/ui/screens/panel/find_script.luau	3383	modified
apps/zgx/ui/screens/panel/home.luau	34254	modified
apps/zgx/ui/screens/panel/home_api.luau	1074	
apps/zgx/ui/screens/panel/init.luau	48244	modified
apps/zgx/ui/screens/panel/lanes_seen.luau	1841	
apps/zgx/ui/screens/panel/previews.luau	3806	
apps/zgx/ui/screens/panel/state.luau	6076	
apps/zgx/ui/screens/panel/terminal.luau	5101	
apps/zgx/ui/screens/panel/terminal_api.luau	1089	
apps/zgx/ui/screens/plugins/consent.luau	10970	modified
apps/zgx/ui/screens/plugins/init.luau	10216	modified
apps/zgx/ui/screens/plugins/menus.luau	980	
apps/zgx/ui/screens/plugins/page.luau	12329	modified
apps/zgx/ui/screens/plugins/permissions.luau	1264	
apps/zgx/ui/screens/plugins/settings.luau	16171	
apps/zgx/ui/screens/plugins/state.luau	1748	
apps/zgx/ui/screens/plugins/waiting.luau	4030	
apps/zgx/ui/screens/plugins/words.luau	22371	modified
apps/zgx/ui/screens/settings/about.luau	13143	
apps/zgx/ui/screens/settings/activity.luau	3429	modified
apps/zgx/ui/screens/settings/add_agent.luau	17572	modified
apps/zgx/ui/screens/settings/appearance.luau	24127	modified
apps/zgx/ui/screens/settings/appshots.luau	8168	
apps/zgx/ui/screens/settings/archived.luau	11684	modified
apps/zgx/ui/screens/settings/browser.luau	6404	modified
apps/zgx/ui/screens/settings/browser_history.luau	9501	modified
apps/zgx/ui/screens/settings/chimes.luau	7006	
apps/zgx/ui/screens/settings/files.luau	2899	
apps/zgx/ui/screens/settings/general.luau	14106	modified
apps/zgx/ui/screens/settings/host.luau	564	
apps/zgx/ui/screens/settings/init.luau	2444	
apps/zgx/ui/screens/settings/main.luau	9570	modified
apps/zgx/ui/screens/settings/mcp.luau	57217	modified
apps/zgx/ui/screens/settings/notifications.luau	6231	modified
apps/zgx/ui/screens/settings/prefs.luau	5815	modified
apps/zgx/ui/screens/settings/projects.luau	17189	modified
apps/zgx/ui/screens/settings/providers.luau	25633	modified
apps/zgx/ui/screens/settings/rename_row.luau	2101	modified
apps/zgx/ui/screens/settings/search.luau	9585	modified
apps/zgx/ui/screens/settings/shortcuts.luau	7016	modified
apps/zgx/ui/screens/settings/sign_in_terminal.luau	3922	modified
apps/zgx/ui/screens/settings/visits.luau	468	modified
apps/zgx/ui/screens/settings/voice.luau	21572	modified
apps/zgx/ui/screens/settings/voice_services.luau	8931	
apps/zgx/ui/screens/settings/wallpaper.luau	2949	
apps/zgx/ui/screens/shell/activity.luau	7017	
apps/zgx/ui/screens/shell/add_project.luau	19228	
apps/zgx/ui/screens/shell/appearance.luau	3234	
apps/zgx/ui/screens/shell/art.luau	225	
apps/zgx/ui/screens/shell/boundary.luau	3277	
apps/zgx/ui/screens/shell/call.luau	23697	
apps/zgx/ui/screens/shell/first_call.luau	2296	
apps/zgx/ui/screens/shell/fit.luau	6611	modified
apps/zgx/ui/screens/shell/fit_policy.luau	3385	modified
apps/zgx/ui/screens/shell/header.luau	5920	modified
apps/zgx/ui/screens/shell/init.luau	17832	modified
apps/zgx/ui/screens/shell/keys.luau	6081	
apps/zgx/ui/screens/shell/lead.luau	5458	modified
apps/zgx/ui/screens/shell/nav.luau	19812	modified
apps/zgx/ui/screens/shell/page.luau	56092	modified
apps/zgx/ui/screens/shell/palette.luau	15888	modified
apps/zgx/ui/screens/shell/plugin_links.luau	1506	
apps/zgx/ui/screens/shell/project_default.luau	2513	
apps/zgx/ui/screens/shell/project_editor.luau	18601	modified
apps/zgx/ui/screens/shell/project_look.luau	4502	
apps/zgx/ui/screens/shell/route.luau	15048	modified
apps/zgx/ui/screens/shell/search.luau	17062	modified
apps/zgx/ui/screens/shell/session_tabs.luau	16597	modified
apps/zgx/ui/screens/shell/settings.luau	17666	modified
apps/zgx/ui/screens/shell/shown.luau	2627	
apps/zgx/ui/screens/shell/sidebar.luau	42444	modified
apps/zgx/ui/screens/shell/split.luau	22443	modified
apps/zgx/ui/screens/shell/tasks.luau	4645	
apps/zgx/ui/screens/shell/terminal_dock.luau	11963	modified
apps/zgx/ui/screens/shell/title_bar.luau	9428	modified
apps/zgx/ui/screens/shell/updates.luau	22022	modified
apps/zgx/ui/screens/shell/view.luau	2840	
apps/zgx/ui/screens/templates/consent.luau	6681	modified
apps/zgx/ui/screens/templates/init.luau	271	
apps/zgx/ui/screens/templates/page.luau	14770	modified
apps/zgx/ui/screens/templates/state.luau	4389	modified
apps/zgx/ui/screens/visits.luau	1564	
apps/zgx/ui/screens/voice_setup.luau	9128	
apps/zgx/ui/scroll_torture_fixture.luau	20345	modified
apps/zgx/ui/segmented_fixture.luau	1298	
apps/zgx/ui/sent_pictures_fixture.luau	2544	
apps/zgx/ui/settings_stub.luau	13187	modified
apps/zgx/ui/shell_fixture.luau	70524	modified
apps/zgx/ui/sidebar_defaults_fixture.luau	634	
apps/zgx/ui/sidebar_fixture.luau	1387	
apps/zgx/ui/table_fixture.luau	7575	modified
apps/zgx/ui/tall_reply_fixture.luau	10570	
apps/zgx/ui/template_consent.luau	610	modified
apps/zgx/ui/template_consent_fixture.luau	2094	modified
apps/zgx/ui/templates/arbor-v2/.base.json	384	renamed
apps/zgx/ui/templates/arbor-v2/ds/sidebar.luau	130623	renamed
apps/zgx/ui/templates/arbor-v2/ds/tokens.luau	12692	renamed
apps/zgx/ui/templates/arbor-v2/screens/chat/composer.luau	37558	renamed
apps/zgx/ui/templates/arbor-v2/screens/chat/lane_tab.luau	28112	renamed
apps/zgx/ui/templates/arbor-v2/screens/panel/init.luau	35974	renamed
apps/zgx/ui/templates/arbor-v2/screens/shell/init.luau	15544	renamed
apps/zgx/ui/templates/arbor-v2/screens/shell/page.luau	17540	renamed
apps/zgx/ui/templates/arbor-v2/screens/shell/view.luau	1590	renamed
apps/zgx/ui/templates_fixture.luau	9054	modified
apps/zgx/ui/tests/accent_throughout.test.luau	2893	modified
apps/zgx/ui/tests/add_agent.test.luau	12196	
apps/zgx/ui/tests/agent_mark.test.luau	1969	
apps/zgx/ui/tests/agent_places.test.luau	2077	
apps/zgx/ui/tests/annotation_flow.test.luau	5109	modified
apps/zgx/ui/tests/appearance_fonts.test.luau	3682	
apps/zgx/ui/tests/appearance_heavier_text.test.luau	1284	
apps/zgx/ui/tests/appshots.test.luau	5294	
apps/zgx/ui/tests/attached_chat_card.test.luau	1494	modified
apps/zgx/ui/tests/attachment_mentions.test.luau	9022	modified
apps/zgx/ui/tests/bot_face.test.luau	1647	
apps/zgx/ui/tests/bots_form.test.luau	6403	
apps/zgx/ui/tests/bots_from_task.test.luau	1563	
apps/zgx/ui/tests/bots_open.test.luau	5489	
apps/zgx/ui/tests/bots_sidebar.test.luau	5333	
apps/zgx/ui/tests/browser_downloads.test.luau	2022	
apps/zgx/ui/tests/browser_in_place.test.luau	9334	modified
apps/zgx/ui/tests/browser_load_error.test.luau	4769	
apps/zgx/ui/tests/browser_settings.test.luau	15542	modified
apps/zgx/ui/tests/card_seed.test.luau	4032	modified
apps/zgx/ui/tests/chart_hover.test.luau	2214	
apps/zgx/ui/tests/chat_actions.test.luau	26233	modified
apps/zgx/ui/tests/chat_catalog_device.test.luau	4604	
apps/zgx/ui/tests/chat_comments.test.luau	2061	
apps/zgx/ui/tests/chat_draft_lift.test.luau	1622	modified
apps/zgx/ui/tests/chat_drop.test.luau	1422	
apps/zgx/ui/tests/chat_find.test.luau	3606	
apps/zgx/ui/tests/chat_fixture_host.test.luau	531	
apps/zgx/ui/tests/chat_in_place.test.luau	29342	
apps/zgx/ui/tests/chat_invocations.test.luau	8406	modified
apps/zgx/ui/tests/chat_links.test.luau	4689	modified
apps/zgx/ui/tests/chat_parity.test.luau	4336	
apps/zgx/ui/tests/chat_question_back.test.luau	644	
apps/zgx/ui/tests/chat_sender.test.luau	1355	
apps/zgx/ui/tests/chat_switch.test.luau	6001	
apps/zgx/ui/tests/chat_tasks.test.luau	8589	
apps/zgx/ui/tests/chat_thought.test.luau	6426	
apps/zgx/ui/tests/chat_warm.test.luau	5765	
apps/zgx/ui/tests/chat_where.test.luau	7706	
apps/zgx/ui/tests/chimes.test.luau	5115	
apps/zgx/ui/tests/chips.test.luau	2978	
apps/zgx/ui/tests/codex_resets.test.luau	8733	
apps/zgx/ui/tests/command_palette_order.test.luau	1198	
apps/zgx/ui/tests/composer_access.test.luau	1407	
apps/zgx/ui/tests/composer_deck.test.luau	8504	
apps/zgx/ui/tests/composer_focus.test.luau	5799	
apps/zgx/ui/tests/composer_in_place.test.luau	1667	
apps/zgx/ui/tests/composer_layout.test.luau	7832	
apps/zgx/ui/tests/composer_motion.test.luau	7464	
apps/zgx/ui/tests/composer_place.test.luau	12089	modified
apps/zgx/ui/tests/composer_press.test.luau	1244	
apps/zgx/ui/tests/coppice_pages.test.luau	4886	
apps/zgx/ui/tests/date_picker.test.luau	4479	
apps/zgx/ui/tests/drawn_themes.test.luau	13848	
apps/zgx/ui/tests/dropdown_long.test.luau	2988	
apps/zgx/ui/tests/editor_menu.test.luau	3444	
apps/zgx/ui/tests/elapsed_time.test.luau	231	
apps/zgx/ui/tests/engine_update.test.luau	2542	
apps/zgx/ui/tests/examples_in_place.test.luau	1413	
apps/zgx/ui/tests/file_tree_in_place.test.luau	1434	
apps/zgx/ui/tests/file_viewer_in_place.test.luau	1997	
apps/zgx/ui/tests/files_in_place.test.luau	30157	
apps/zgx/ui/tests/files_narrow.test.luau	3954	
apps/zgx/ui/tests/files_settings.test.luau	2796	
apps/zgx/ui/tests/first_call.test.luau	2003	
apps/zgx/ui/tests/first_launch.test.luau	5834	
apps/zgx/ui/tests/fit.test.luau	5077	
apps/zgx/ui/tests/focus_composer.test.luau	4553	
apps/zgx/ui/tests/forward_in_place.test.luau	1138	
apps/zgx/ui/tests/git_changes_scroll.test.luau	3271	
apps/zgx/ui/tests/git_diff.test.luau	974	modified
apps/zgx/ui/tests/git_pages.test.luau	2015	
apps/zgx/ui/tests/glass_tint.test.luau	1182	
apps/zgx/ui/tests/hover_lane.test.luau	3975	
apps/zgx/ui/tests/keep_running.test.luau	1281	
apps/zgx/ui/tests/keys.test.luau	2171	
apps/zgx/ui/tests/lanes_in_place.test.luau	15684	
apps/zgx/ui/tests/language.test.luau	2864	
apps/zgx/ui/tests/launch_keys.test.luau	1052	
apps/zgx/ui/tests/lazy_markdown.test.luau	2217	
apps/zgx/ui/tests/lead_call.test.luau	4074	
apps/zgx/ui/tests/lead_memory.test.luau	1593	
apps/zgx/ui/tests/lead_open_call.test.luau	9727	
apps/zgx/ui/tests/lead_portrait.test.luau	1274	
apps/zgx/ui/tests/lead_shows.test.luau	3067	
apps/zgx/ui/tests/lead_voices.test.luau	4322	
apps/zgx/ui/tests/legacy/shell_fixture.luau	386	
apps/zgx/ui/tests/lightbox.test.luau	6813	
apps/zgx/ui/tests/link_menus.test.luau	7773	modified
apps/zgx/ui/tests/main_screen.test.luau	8554	
apps/zgx/ui/tests/markdown_edit.test.luau	1175	
apps/zgx/ui/tests/markdown_pictures.test.luau	1775	
apps/zgx/ui/tests/markdown_streaming.test.luau	779	
apps/zgx/ui/tests/markdown_table.test.luau	11251	
apps/zgx/ui/tests/markdown_window.test.luau	478	
apps/zgx/ui/tests/math_in_place.test.luau	2359	modified
apps/zgx/ui/tests/mention_launcher.test.luau	10297	modified
apps/zgx/ui/tests/mention_sessions.test.luau	6247	
apps/zgx/ui/tests/mentions.test.luau	5876	modified
apps/zgx/ui/tests/menu_list_follows.test.luau	2617	
apps/zgx/ui/tests/menu_list_inset.test.luau	7084	
apps/zgx/ui/tests/mermaid.test.luau	2937	
apps/zgx/ui/tests/model_accounts.test.luau	5222	
apps/zgx/ui/tests/model_accounts_providers.test.luau	8405	
apps/zgx/ui/tests/model_picker_in_place.test.luau	9772	
apps/zgx/ui/tests/model_picker_motion.test.luau	3692	
apps/zgx/ui/tests/model_picker_sources.test.luau	6821	
apps/zgx/ui/tests/new_chat_composer_top.test.luau	2725	
apps/zgx/ui/tests/new_chat_remembers.test.luau	6008	
apps/zgx/ui/tests/new_project.test.luau	12775	
apps/zgx/ui/tests/onboarding_order.test.luau	389	
apps/zgx/ui/tests/open_links.test.luau	825	
apps/zgx/ui/tests/pane_floor.test.luau	14012	
apps/zgx/ui/tests/panel_context.test.luau	2730	
apps/zgx/ui/tests/panel_corner.test.luau	3745	
apps/zgx/ui/tests/panel_home.test.luau	43765	modified
apps/zgx/ui/tests/panel_in_place.test.luau	35917	
apps/zgx/ui/tests/panel_shell.test.luau	11812	
apps/zgx/ui/tests/panel_widths.test.luau	2407	
apps/zgx/ui/tests/plugin_compose_replace.test.luau	1589	
apps/zgx/ui/tests/plugin_draft_read.test.luau	1362	modified
apps/zgx/ui/tests/plugin_links.test.luau	2056	
apps/zgx/ui/tests/plugin_settings.test.luau	15121	modified
apps/zgx/ui/tests/plugin_surfaces.test.luau	1194	
apps/zgx/ui/tests/plugins_consent.test.luau	9432	
apps/zgx/ui/tests/plugins_in_place.test.luau	10070	
apps/zgx/ui/tests/private_text.test.luau	2680	
apps/zgx/ui/tests/project_default.test.luau	4172	
apps/zgx/ui/tests/project_edit.test.luau	6432	modified
apps/zgx/ui/tests/project_icon.test.luau	888	
apps/zgx/ui/tests/provider_groups.test.luau	11377	
apps/zgx/ui/tests/providers_stability.test.luau	3195	
apps/zgx/ui/tests/queue_attachments.test.luau	5158	
apps/zgx/ui/tests/reduce_motion.test.luau	4538	
apps/zgx/ui/tests/reply_images.test.luau	2782	
apps/zgx/ui/tests/reply_pictures.test.luau	6271	
apps/zgx/ui/tests/review_in_place.test.luau	1723	
apps/zgx/ui/tests/running_tray.test.luau	5621	
apps/zgx/ui/tests/scrollbars_unfaded.test.luau	1235	
apps/zgx/ui/tests/segmented.test.luau	3093	
apps/zgx/ui/tests/sent_pictures.test.luau	3520	
apps/zgx/ui/tests/session_card_place.test.luau	952	
apps/zgx/ui/tests/session_opening.test.luau	1449	
apps/zgx/ui/tests/session_tabs.test.luau	23934	
apps/zgx/ui/tests/settings_archived.test.luau	11872	
apps/zgx/ui/tests/settings_in_place.test.luau	22671	modified
apps/zgx/ui/tests/settings_mcp.test.luau	1926	
apps/zgx/ui/tests/settings_projects.test.luau	8465	modified
apps/zgx/ui/tests/shell_in_place.test.luau	34175	
apps/zgx/ui/tests/shell_keyboard.test.luau	3310	
apps/zgx/ui/tests/shell_relaunch.test.luau	4286	
apps/zgx/ui/tests/shell_reload.test.luau	1991	
apps/zgx/ui/tests/shell_route_history.test.luau	805	
apps/zgx/ui/tests/shell_route_motion.test.luau	6409	
apps/zgx/ui/tests/side_chat_attach.test.luau	5145	modified
apps/zgx/ui/tests/side_chat_parity.test.luau	8066	
apps/zgx/ui/tests/side_chat_queue.test.luau	5965	
apps/zgx/ui/tests/sidebar_activity.test.luau	8002	
apps/zgx/ui/tests/sidebar_archived.test.luau	2430	
apps/zgx/ui/tests/sidebar_defaults.test.luau	543	
apps/zgx/ui/tests/sidebar_delete_children.test.luau	1120	
apps/zgx/ui/tests/sidebar_delete_refused.test.luau	913	
apps/zgx/ui/tests/sidebar_device_new_chat.test.luau	3055	
apps/zgx/ui/tests/sidebar_empty_projects.test.luau	8507	
apps/zgx/ui/tests/sidebar_filter_name.test.luau	797	
apps/zgx/ui/tests/sidebar_groups.test.luau	6766	
apps/zgx/ui/tests/sidebar_in_place.test.luau	4414	
apps/zgx/ui/tests/sidebar_jump_hints.test.luau	3049	
apps/zgx/ui/tests/sidebar_motion.test.luau	5842	
apps/zgx/ui/tests/sidebar_panel_parity.test.luau	5230	
apps/zgx/ui/tests/sidebar_repository.test.luau	1676	
apps/zgx/ui/tests/sidebar_tree.test.luau	13202	
apps/zgx/ui/tests/solid_text.test.luau	1478	modified
apps/zgx/ui/tests/split_jump.test.luau	2018	
apps/zgx/ui/tests/split_pills.test.luau	7728	
apps/zgx/ui/tests/startup_account.test.luau	983	
apps/zgx/ui/tests/status_ring_phase.test.luau	1058	
apps/zgx/ui/tests/streaming_veil.test.luau	3234	
apps/zgx/ui/tests/task_outcome.test.luau	3686	
apps/zgx/ui/tests/task_quota.test.luau	2274	
apps/zgx/ui/tests/templates_consent.test.luau	2587	
apps/zgx/ui/tests/templates_in_place.test.luau	10034	modified
apps/zgx/ui/tests/templates_previews.test.luau	1642	modified
apps/zgx/ui/tests/thought_fold_motion.test.luau	1196	
apps/zgx/ui/tests/time_ago.test.luau	1380	
apps/zgx/ui/tests/toasts.test.luau	2044	
apps/zgx/ui/tests/tool_detail.test.luau	7392	
apps/zgx/ui/tests/tool_pictures.test.luau	1972	
apps/zgx/ui/tests/transcript_focus_scroll.test.luau	1847	
apps/zgx/ui/tests/transcript_history_above.test.luau	2481	
apps/zgx/ui/tests/transcript_places.test.luau	1605	
apps/zgx/ui/tests/transcript_return.test.luau	3109	
apps/zgx/ui/tests/transcript_return_end.test.luau	6185	
apps/zgx/ui/tests/transcript_return_later.test.luau	3649	
apps/zgx/ui/tests/transcript_scroll_away.test.luau	1544	
apps/zgx/ui/tests/transcript_scroll_up.test.luau	2780	
apps/zgx/ui/tests/transcript_tall_reply_scroll.test.luau	1068	
apps/zgx/ui/tests/turn_and_outbox.test.luau	1868	
apps/zgx/ui/tests/ui_errors.test.luau	5768	
apps/zgx/ui/tests/updates_button.test.luau	10520	
apps/zgx/ui/tests/voice_models.test.luau	5422	modified
apps/zgx/ui/tests/voice_services.test.luau	3183	
apps/zgx/ui/tests/voice_wave.test.luau	1395	
apps/zgx/ui/tests/waiting_toasts.test.luau	5121	
apps/zgx/ui/tests/wallpaper.test.luau	3740	
apps/zgx/ui/text_area_dictation_fixture.luau	1600	
apps/zgx/ui/theme.luau	11	
apps/zgx/ui/theme_check_fixture.luau	1566	
apps/zgx/ui/theme_fixture.luau	13364	
apps/zgx/ui/titlebar_fixture.luau	1180	modified
apps/zgx/ui/tool_detail_fixture.luau	4006	
apps/zgx/ui/tool_pictures_fixture.luau	1041	
apps/zgx/ui/tree_fixture.luau	684	
apps/zgx/ui/two_fields_dictation_fixture.luau	1571	
apps/zgx/ui/ui_errors_fixture.luau	11398	
apps/zgx/ui/updates_fixture.luau	277	
apps/zgx/ui/v0327_luau_stability_fixture.luau	10305	modified
apps/zgx/ui/viewer_fixture.luau	601	modified
apps/zgx/ui/visuals_fixture.luau	8165	modified
apps/zgx/ui/visuals_folder_fixture.luau	433	
apps/zgx/ui/visuals_waiting_fixture.luau	217	
apps/zgx/ui/voice_fixture.luau	170	
apps/zgx/ui/waiting_toasts_fixture.luau	3390	modified
assets/file-icons/LICENSE.symbols	1074	
assets/file-icons/README.md	421	
assets/file-icons/files/angular-component.svg	403	
assets/file-icons/files/angular-directive.svg	407	
assets/file-icons/files/angular-guard.svg	407	
assets/file-icons/files/angular-module.svg	407	
assets/file-icons/files/angular-pipe.svg	407	
assets/file-icons/files/angular-service.svg	403	
assets/file-icons/files/angular.svg	403	
assets/file-icons/files/animate.svg	3214	
assets/file-icons/files/astro.svg	2422	
assets/file-icons/files/audio.svg	424	
assets/file-icons/files/babel.svg	1892	
assets/file-icons/files/biome.svg	387	
assets/file-icons/files/brackets-blue.svg	1490	
assets/file-icons/files/brackets-gray.svg	1490	
assets/file-icons/files/brackets-green.svg	1490	
assets/file-icons/files/brackets-orange.svg	1490	
assets/file-icons/files/brackets-pink.svg	1490	
assets/file-icons/files/brackets-purple.svg	1490	
assets/file-icons/files/brackets-red.svg	1490	
assets/file-icons/files/brackets-sky.svg	1490	
assets/file-icons/files/brackets-yellow.svg	1490	
assets/file-icons/files/browserslist.svg	3204	
assets/file-icons/files/bruno.svg	3900	
assets/file-icons/files/bun.svg	9098	
assets/file-icons/files/c.svg	1492	
assets/file-icons/files/caddy.svg	4003	
assets/file-icons/files/capacitor.svg	442	
assets/file-icons/files/clapper.svg	482	
assets/file-icons/files/claude.svg	9517	
assets/file-icons/files/clojure.svg	2642	
assets/file-icons/files/cloudflare-workers.svg	1517	
assets/file-icons/files/cmake.svg	356	
assets/file-icons/files/code-blue.svg	502	
assets/file-icons/files/code-gray.svg	502	
assets/file-icons/files/code-green.svg	502	
assets/file-icons/files/code-orange.svg	496	
assets/file-icons/files/code-pink.svg	502	
assets/file-icons/files/code-purple.svg	502	
assets/file-icons/files/code-red.svg	496	
assets/file-icons/files/code-sky.svg	502	
assets/file-icons/files/code-yellow.svg	496	
assets/file-icons/files/coffeescript.svg	782	
assets/file-icons/files/coldfusion.svg	2058	
assets/file-icons/files/compressed.svg	1003	
assets/file-icons/files/contentlayer.svg	2708	
assets/file-icons/files/cplus.svg	1908	
assets/file-icons/files/crystal.svg	300	
assets/file-icons/files/csharp.svg	1771	
assets/file-icons/files/csv.svg	6308	
assets/file-icons/files/cucumber.svg	4132	
assets/file-icons/files/cuda.svg	1397	
assets/file-icons/files/cursor.svg	794	
assets/file-icons/files/cypress.svg	1631	
assets/file-icons/files/dart.svg	843	
assets/file-icons/files/database.svg	4865	
assets/file-icons/files/deno.svg	2026	
assets/file-icons/files/docker-green.svg	5200	
assets/file-icons/files/docker-orange.svg	5200	
assets/file-icons/files/docker-pink.svg	5199	
assets/file-icons/files/docker-purple.svg	5200	
assets/file-icons/files/docker-red.svg	5198	
assets/file-icons/files/docker-yellow.svg	5201	
assets/file-icons/files/docker.svg	3562	
assets/file-icons/files/document.svg	437	
assets/file-icons/files/docusaurus.svg	19660	
assets/file-icons/files/drawio.svg	539	
assets/file-icons/files/drizzle.svg	1166	
assets/file-icons/files/dts.svg	2901	
assets/file-icons/files/dune.svg	1007	
assets/file-icons/files/earthfile.svg	3322	
assets/file-icons/files/editorconfig.svg	8957	
assets/file-icons/files/elixir.svg	779	
assets/file-icons/files/erlang.svg	839	
assets/file-icons/files/eslint.svg	1523	
assets/file-icons/files/exe.svg	1328	
assets/file-icons/files/expressive-code.svg	48148	
assets/file-icons/files/firebase.svg	1370	
assets/file-icons/files/font.svg	3714	
assets/file-icons/files/fortran.svg	2626	
assets/file-icons/files/fresh.svg	3034	
assets/file-icons/files/fsharp.svg	646	
assets/file-icons/files/func.svg	800	
assets/file-icons/files/gatsby.svg	832	
assets/file-icons/files/gdextension.svg	1366	
assets/file-icons/files/gdignore.svg	1366	
assets/file-icons/files/gdproject.svg	1366	
assets/file-icons/files/gdscript.svg	1366	
assets/file-icons/files/gdshader.svg	1366	
assets/file-icons/files/gear.svg	1168	
assets/file-icons/files/gif.svg	1291	
assets/file-icons/files/git.svg	1119	
assets/file-icons/files/github.svg	1407	
assets/file-icons/files/gitlab.svg	1933	
assets/file-icons/files/gleam.svg	5299	
assets/file-icons/files/globe.svg	668	
assets/file-icons/files/go-green.svg	3198	
assets/file-icons/files/go-orange.svg	3198	
assets/file-icons/files/go-pink.svg	3198	
assets/file-icons/files/go-purple.svg	3198	
assets/file-icons/files/go-red.svg	3198	
assets/file-icons/files/go-yellow.svg	3198	
assets/file-icons/files/go.svg	3223	
assets/file-icons/files/gradle.svg	3215	
assets/file-icons/files/graphql.svg	2102	
assets/file-icons/files/gulp.svg	543	
assets/file-icons/files/h.svg	694	
assets/file-icons/files/haml.svg	2899	
assets/file-icons/files/haskell.svg	487	
assets/file-icons/files/http.svg	1942	
assets/file-icons/files/hugo.svg	62148	
assets/file-icons/files/i18n.svg	674	
assets/file-icons/files/ignore.svg	1036	
assets/file-icons/files/illustrator.svg	847	
assets/file-icons/files/image.svg	403	
assets/file-icons/files/ionic.svg	1216	
assets/file-icons/files/java.svg	835	
assets/file-icons/files/jenkins.svg	22368	
assets/file-icons/files/jest.svg	3915	
assets/file-icons/files/js-test.svg	2518	
assets/file-icons/files/js.svg	2518	
assets/file-icons/files/julia-markdown.svg	721	
assets/file-icons/files/julia.svg	789	
assets/file-icons/files/keystatic.svg	469	
assets/file-icons/files/knip.svg	3192	
assets/file-icons/files/kotlin.svg	234	
assets/file-icons/files/kubb.svg	90663	
assets/file-icons/files/laravel.svg	3156	
assets/file-icons/files/license.svg	808	
assets/file-icons/files/link.svg	1051	
assets/file-icons/files/liquid.svg	324	
assets/file-icons/files/lock.svg	1150	
assets/file-icons/files/lua.svg	780	
assets/file-icons/files/luau.svg	770	
assets/file-icons/files/lunaria.svg	5360	
assets/file-icons/files/markdoc.svg	849	
assets/file-icons/files/markdown.svg	330	
assets/file-icons/files/maven.svg	2925	
assets/file-icons/files/mdx.svg	362	
assets/file-icons/files/minecraft.svg	561	
assets/file-icons/files/mongo.svg	715	
assets/file-icons/files/nest-controller.svg	12523	
assets/file-icons/files/nest-decorator.svg	12523	
assets/file-icons/files/nest-guard.svg	12523	
assets/file-icons/files/nest-middleware.svg	12523	
assets/file-icons/files/nest-service.svg	12523	
assets/file-icons/files/nest.svg	12523	
assets/file-icons/files/netlify.svg	1468	
assets/file-icons/files/next.svg	730	
assets/file-icons/files/nim.svg	1207	
assets/file-icons/files/nix.svg	1061	
assets/file-icons/files/node.svg	2446	
assets/file-icons/files/nodemon.svg	2116	
assets/file-icons/files/notebook.svg	359	
assets/file-icons/files/npm.svg	621	
assets/file-icons/files/nunjucks.svg	570	
assets/file-icons/files/nuxt.png	567	
assets/file-icons/files/nuxt.svg	1224	
assets/file-icons/files/nx.svg	2729	
assets/file-icons/files/ocaml.svg	4456	
assets/file-icons/files/orval.svg	12399	
assets/file-icons/files/oxc.svg	1145	
assets/file-icons/files/panda.svg	2020	
assets/file-icons/files/patch.svg	1738	
assets/file-icons/files/pdf.svg	7623	
assets/file-icons/files/perl.svg	4711	
assets/file-icons/files/photoshop.svg	1318	
assets/file-icons/files/php.svg	2874	
assets/file-icons/files/pkl.svg	3520	
assets/file-icons/files/pnpm.svg	1915	
assets/file-icons/files/postcss.svg	842	
assets/file-icons/files/prettier.svg	5215	
assets/file-icons/files/prisma.svg	641	
assets/file-icons/files/proto.svg	1325	
assets/file-icons/files/pug.svg	9882	
assets/file-icons/files/pulumi.svg	2760	
assets/file-icons/files/puppeteer.svg	13786	
assets/file-icons/files/puzzle.svg	962	
assets/file-icons/files/python.svg	1678	
assets/file-icons/files/r.svg	1263	
assets/file-icons/files/razor.svg	1303	
assets/file-icons/files/react-test.svg	1004	
assets/file-icons/files/react-ts.svg	956	
assets/file-icons/files/react.svg	956	
assets/file-icons/files/redux-actions.svg	2169	
assets/file-icons/files/redux-effects.svg	2169	
assets/file-icons/files/redux-facade.svg	2169	
assets/file-icons/files/redux-reducer.svg	2169	
assets/file-icons/files/redux-selector.svg	2169	
assets/file-icons/files/rescript-interface.svg	2380	
assets/file-icons/files/rescript.svg	1821	
assets/file-icons/files/resource.svg	629	
assets/file-icons/files/robot.svg	1326	
assets/file-icons/files/rolldown.svg	549	
assets/file-icons/files/rome.svg	2270	
assets/file-icons/files/rsbuild.svg	68569	
assets/file-icons/files/rslib.svg	141111	
assets/file-icons/files/rspack.svg	92069	
assets/file-icons/files/ruby.svg	1284	
assets/file-icons/files/rust.svg	9930	
assets/file-icons/files/sanity.svg	828	
assets/file-icons/files/sass.svg	5436	
assets/file-icons/files/sbt.svg	578	
assets/file-icons/files/scala.svg	1993	
assets/file-icons/files/severless.svg	467	
assets/file-icons/files/shadcn.svg	331	
assets/file-icons/files/shell.svg	342	
assets/file-icons/files/slint.svg	865	
assets/file-icons/files/solidity.svg	1064	
assets/file-icons/files/statamic-antlers.svg	1494	
assets/file-icons/files/storybook.svg	1993	
assets/file-icons/files/stylelint.svg	2379	
assets/file-icons/files/stylus.svg	698	
assets/file-icons/files/supabase.svg	1132	
assets/file-icons/files/svelte-service.svg	16727	
assets/file-icons/files/svelte-ts.svg	14726	
assets/file-icons/files/svelte.svg	14674	
assets/file-icons/files/svg.svg	438	
assets/file-icons/files/svx.svg	362	
assets/file-icons/files/swc.svg	3077	
assets/file-icons/files/swift.svg	1624	
assets/file-icons/files/tailwind.svg	916	
assets/file-icons/files/taskfile.svg	388	
assets/file-icons/files/tauri.svg	1875	
assets/file-icons/files/terraform.svg	358	
assets/file-icons/files/tex.svg	644	
assets/file-icons/files/text.svg	297	
assets/file-icons/files/ts-test.svg	1977	
assets/file-icons/files/ts-types.svg	1977	
assets/file-icons/files/ts.svg	1977	
assets/file-icons/files/tsconfig.svg	2269	
assets/file-icons/files/turborepo.svg	1229	
assets/file-icons/files/twig.svg	1078	
assets/file-icons/files/typst.svg	344	
assets/file-icons/files/unocss.svg	1031	
assets/file-icons/files/uv.svg	473	
assets/file-icons/files/v.svg	1368	
assets/file-icons/files/vanilla-extract.svg	6630	
assets/file-icons/files/vercel.svg	155	
assets/file-icons/files/video.svg	490	
assets/file-icons/files/visual-studio.svg	2980	
assets/file-icons/files/vite.svg	711	
assets/file-icons/files/vitest.svg	516	
assets/file-icons/files/vue.svg	314	
assets/file-icons/files/webgpu.svg	396	
assets/file-icons/files/webpack.svg	2661	
assets/file-icons/files/xml.svg	704	
assets/file-icons/files/yaml.svg	255	
assets/file-icons/files/yarn.svg	8511	
assets/file-icons/files/yummacss.svg	874	
assets/file-icons/files/zig.svg	368	
assets/file-icons/folders/folder-actions.svg	2691	
assets/file-icons/folders/folder-android.svg	6278	
assets/file-icons/folders/folder-angular.svg	846	
assets/file-icons/folders/folder-app.svg	1401	
assets/file-icons/folders/folder-assets.svg	1260	
assets/file-icons/folders/folder-aws.svg	2814	
assets/file-icons/folders/folder-azure.svg	1316	
assets/file-icons/folders/folder-blue-code.svg	1000	
assets/file-icons/folders/folder-blue-outline.svg	655	
assets/file-icons/folders/folder-blue.svg	636	
assets/file-icons/folders/folder-bruno.svg	4242	
assets/file-icons/folders/folder-build.svg	1273	
assets/file-icons/folders/folder-changeset.svg	1350	
assets/file-icons/folders/folder-claude.svg	10095	
assets/file-icons/folders/folder-config.svg	1637	
assets/file-icons/folders/folder-constants.svg	784	
assets/file-icons/folders/folder-context.svg	778	
assets/file-icons/folders/folder-core.svg	3832	
assets/file-icons/folders/folder-cursor.svg	1247	
assets/file-icons/folders/folder-cypress.svg	4612	
assets/file-icons/folders/folder-database.svg	1533	
assets/file-icons/folders/folder-docker.svg	4053	
assets/file-icons/folders/folder-documents.svg	1090	
assets/file-icons/folders/folder-drizzle.svg	1612	
assets/file-icons/folders/folder-effects.svg	2691	
assets/file-icons/folders/folder-expo.svg	1278	
assets/file-icons/folders/folder-facade.svg	2691	
assets/file-icons/folders/folder-firebase.svg	1822	
assets/file-icons/folders/folder-fonts.svg	4414	
assets/file-icons/folders/folder-github.svg	1865	
assets/file-icons/folders/folder-gitlab.svg	2426	
assets/file-icons/folders/folder-globe.svg	1145	
assets/file-icons/folders/folder-godot.svg	1580	
assets/file-icons/folders/folder-gradle.svg	3664	
assets/file-icons/folders/folder-graphql.svg	2591	
assets/file-icons/folders/folder-gray-code.svg	1000	
assets/file-icons/folders/folder-gray-outline.svg	655	
assets/file-icons/folders/folder-gray.svg	636	
assets/file-icons/folders/folder-green-code.svg	1000	
assets/file-icons/folders/folder-green-outline.svg	655	
assets/file-icons/folders/folder-green.svg	636	
assets/file-icons/folders/folder-helpers.svg	2685	
assets/file-icons/folders/folder-hooks.svg	1084	
assets/file-icons/folders/folder-i18n.svg	1174	
assets/file-icons/folders/folder-images.svg	927	
assets/file-icons/folders/folder-interceptors.svg	715	
assets/file-icons/folders/folder-interfaces.svg	1600	
assets/file-icons/folders/folder-ios.svg	1549	
assets/file-icons/folders/folder-js.svg	3023	
assets/file-icons/folders/folder-layout.svg	1284	
assets/file-icons/folders/folder-lock.svg	1717	
assets/file-icons/folders/folder-mail.svg	901	
assets/file-icons/folders/folder-maven.svg	3391	
assets/file-icons/folders/folder-middleware.svg	1429	
assets/file-icons/folders/folder-models.svg	1600	
assets/file-icons/folders/folder-modules.svg	1481	
assets/file-icons/folders/folder-mongo.svg	1198	
assets/file-icons/folders/folder-netlify.svg	1882	
assets/file-icons/folders/folder-next.svg	2023	
assets/file-icons/folders/folder-nginx.svg	1956	
assets/file-icons/folders/folder-node-modules.svg	3083	
assets/file-icons/folders/folder-open.svg	407	
assets/file-icons/folders/folder-orange-code-1.svg	1008	
assets/file-icons/folders/folder-orange-code-2.svg	1008	
assets/file-icons/folders/folder-orange-code-3.svg	1008	
assets/file-icons/folders/folder-orange-code-4.svg	1008	
assets/file-icons/folders/folder-orange-code.svg	1000	
assets/file-icons/folders/folder-orange-outline.svg	655	
assets/file-icons/folders/folder-orange.svg	636	
assets/file-icons/folders/folder-pink-code.svg	1000	
assets/file-icons/folders/folder-pink-outline.svg	654	
assets/file-icons/folders/folder-pink.svg	636	
assets/file-icons/folders/folder-pipes.svg	1220	
assets/file-icons/folders/folder-prisma.svg	1133	
assets/file-icons/folders/folder-providers.svg	1637	
assets/file-icons/folders/folder-purple-code.svg	1000	
assets/file-icons/folders/folder-purple-outline.svg	655	
assets/file-icons/folders/folder-purple.svg	636	
assets/file-icons/folders/folder-react.svg	1644	
assets/file-icons/folders/folder-red-code.svg	1000	
assets/file-icons/folders/folder-red-outline.svg	655	
assets/file-icons/folders/folder-red.svg	636	
assets/file-icons/folders/folder-redis.svg	107092	
assets/file-icons/folders/folder-reducer.svg	2691	
assets/file-icons/folders/folder-router.svg	983	
assets/file-icons/folders/folder-sass.svg	5933	
assets/file-icons/folders/folder-selector.svg	2691	
assets/file-icons/folders/folder-services.svg	1637	
assets/file-icons/folders/folder-shared.svg	2094	
assets/file-icons/folders/folder-sky-code.svg	1000	
assets/file-icons/folders/folder-sky-outline.svg	655	
assets/file-icons/folders/folder-sky.svg	636	
assets/file-icons/folders/folder-src.svg	1008	
assets/file-icons/folders/folder-supabase.svg	1614	
assets/file-icons/folders/folder-target.svg	1396	
assets/file-icons/folders/folder-tauri.svg	2308	
assets/file-icons/folders/folder-tina.svg	1731	
assets/file-icons/folders/folder-utils.svg	1576	
assets/file-icons/folders/folder-vercel.svg	649	
assets/file-icons/folders/folder-vscode.svg	5051	
assets/file-icons/folders/folder-yellow-code.svg	1000	
assets/file-icons/folders/folder-yellow-outline.svg	655	
assets/file-icons/folders/folder-yellow.svg	636	
assets/file-icons/folders/folder-zed.svg	1404	
assets/file-icons/folders/folder.svg	392	
assets/fonts/Geist-Bold.ttf	128824	
assets/fonts/Geist-BoldItalic.ttf	130600	
assets/fonts/Geist-Italic.ttf	128284	
assets/fonts/Geist-Medium.ttf	127660	
assets/fonts/Geist-MediumItalic.ttf	129904	
assets/fonts/Geist-SemiBold.ttf	127872	
assets/fonts/Geist-SemiBoldItalic.ttf	130840	
assets/fonts/Geist.ttf	126048	
assets/fonts/GeistMono-Bold.ttf	150492	
assets/fonts/GeistMono-BoldItalic.ttf	157016	
assets/fonts/GeistMono-Italic.ttf	154508	
assets/fonts/GeistMono-Medium.ttf	149328	
assets/fonts/GeistMono-MediumItalic.ttf	155824	
assets/fonts/GeistMono-SemiBold.ttf	149700	
assets/fonts/GeistMono-SemiBoldItalic.ttf	156584	
assets/fonts/GeistMono.ttf	148516	
assets/fonts/licenses/Geist-OFL.txt	4383	
assets/fonts/licenses/THIRD_PARTY_NOTICES.md	362	
assets/icon.svg	587	
assets/icons/action-build.svg	324	
assets/icons/action-configure.svg	405	
assets/icons/action-debug.svg	386	
assets/icons/action-lint.svg	326	
assets/icons/action-play.svg	294	
assets/icons/action-test.svg	383	
assets/icons/add-circle.svg	232	
assets/icons/alt-arrow-down.svg	208	
assets/icons/alt-arrow-left.svg	209	
assets/icons/alt-arrow-right.svg	208	
assets/icons/alt-arrow-up.svg	209	
assets/icons/antigravity-mark.svg	355	
assets/icons/archive-minimalistic.svg	615	
assets/icons/archive-up-minimalistic.svg	627	
assets/icons/arrow-down.svg	230	
assets/icons/arrow-left.svg	209	
assets/icons/arrow-right.svg	212	
assets/icons/arrow-up-right.svg	240	
assets/icons/arrow-up.svg	229	
assets/icons/bell.svg	486	
assets/icons/bot.svg	963	
assets/icons/calendar.svg	339	
assets/icons/chat-round-line.svg	587	
assets/icons/check.svg	195	
assets/icons/checklist.svg	313	
assets/icons/claude-mark.svg	1949	
assets/icons/clock-circle.svg	256	
assets/icons/close-circle.svg	240	
assets/icons/close.svg	188	
assets/icons/cloud.svg	273	
assets/icons/collapse-arrows.svg	216	
assets/icons/command.svg	267	
assets/icons/copy.svg	629	
assets/icons/cursor-mark.svg	546	
assets/icons/cursor-square.svg	1156	
assets/icons/cursor.svg	925	
assets/icons/danger-triangle.svg	478	
assets/icons/devin-mark.svg	1451	
assets/icons/document-add.svg	815	
assets/icons/document.svg	396	
assets/icons/drag-handle.svg	372	
assets/icons/expand-arrows.svg	214	
assets/icons/eye-closed.svg	305	
assets/icons/eye.svg	293	
assets/icons/fast-tier-bold.svg	200	
assets/icons/fast-tier.svg	201	
assets/icons/file-code.svg	298	
assets/icons/file-data.svg	307	
assets/icons/file-image.svg	316	
assets/icons/file-markdown.svg	300	
assets/icons/file-style.svg	298	
assets/icons/file-tree.svg	336	
assets/icons/floppy-disk.svg	313	
assets/icons/fold-vertical.svg	249	
assets/icons/folder-tree.svg	1880	
assets/icons/folder-with-files.svg	689	
assets/icons/folder.svg	272	
assets/icons/fork.svg	342	
assets/icons/fx-mark.svg	213	
assets/icons/gallery.svg	334	
assets/icons/git-branch.svg	321	
assets/icons/github-mark.svg	670	
assets/icons/global.svg	717	
assets/icons/globe.svg	1074	
assets/icons/grok-mark.svg	976	
assets/icons/hard-drive.svg	498	
assets/icons/hermes-mark.svg	19784	
assets/icons/home.svg	414	
assets/icons/info-circle.svg	274	
assets/icons/key-minimalistic.svg	1811	
assets/icons/keyboard.svg	812	
assets/icons/laptop.svg	666	
assets/icons/list.svg	199	
assets/icons/logout-2.svg	483	
assets/icons/magic-stick-3.svg	2055	
assets/icons/magnifer.svg	239	
assets/icons/microphone-off.svg	356	
assets/icons/microphone.svg	285	
assets/icons/minus.svg	165	
assets/icons/monitor.svg	419	
assets/icons/moon.svg	1389	
assets/icons/more-horizontal.svg	278	
assets/icons/muse-mark.svg	1582	
assets/icons/openai-mark.svg	1655	
assets/icons/opencode-mark.svg	255	
assets/icons/palette-search.svg	226	
assets/icons/paperclip.svg	393	
assets/icons/pen-new-square.svg	785	
assets/icons/pen.svg	605	
assets/icons/phone-hang-up.svg	383	
assets/icons/pi-mark.svg	271	
assets/icons/pin.svg	258	
assets/icons/plus.svg	196	
assets/icons/project-default.svg	354	
assets/icons/pull-request-draft.svg	522	
assets/icons/pull-request.svg	358	
assets/icons/queue-check.svg	234	
assets/icons/queue-close.svg	220	
assets/icons/queue-drag-handle.svg	442	
assets/icons/queue-paperclip.svg	529	
assets/icons/queue-send.svg	331	
assets/icons/refresh.svg	565	
assets/icons/remote-server.svg	1717	
assets/icons/restart.svg	281	
assets/icons/return.svg	244	
assets/icons/settings-minimalistic.svg	641	
assets/icons/settings.svg	1677	
assets/icons/smartphone.svg	384	
assets/icons/sort-vertical.svg	270	
assets/icons/sort.svg	201	
assets/icons/split-columns.svg	391	
assets/icons/star-bold.svg	309	
assets/icons/star.svg	301	
assets/icons/stop.svg	134	
assets/icons/sun.svg	954	
assets/icons/tag.svg	398	
assets/icons/terminal.svg	400	
assets/icons/trash-bin-minimalistic.svg	391	
assets/icons/tuning.svg	307	
assets/icons/volume-loud.svg	595	
assets/icons/wallet.svg	388	
assets/icons/widget.svg	847	
assets/icons/wifi-off.svg	459	
assets/icons/window-maximize.svg	203	
assets/icons/window-minimize.svg	167	
assets/icons/window-restore.svg	317	
assets/icons/worktree.svg	328	
assets/icons/wrap-text.svg	564	
assets/icons/zeron-logo.svg	453	
assets/sounds/appshot.wav	128684	
assets/sounds/attention.wav	124844	
assets/sounds/done.wav	99884	
assets/sounds/request.wav	115244	
assets/sounds/voice-end.wav	165164	
assets/sounds/voice-start.wav	172844	
crates/cli/Cargo.toml	533	
crates/cli/src/daemon.rs	13611	
crates/cli/src/env.rs	268	
crates/cli/src/lib.rs	29147	modified
crates/cli/src/logging.rs	13720	
crates/cli/src/paths.rs	4490	
crates/cli/src/update_cli.rs	6634	
crates/doc/Cargo.toml	370	
crates/doc/examples/app_sum_fixture.rs	2781	
crates/doc/examples/big_chat_costs.rs	3177	
crates/doc/examples/gen_fixture.rs	2728	
crates/doc/examples/rebuild_whale.rs	2041	
crates/doc/src/commands.rs	11157	modified
crates/doc/src/constants.rs	511	
crates/doc/src/lib.rs	369	
crates/doc/src/parts.rs	77053	modified
crates/doc/src/queue.rs	23866	
crates/doc/src/rebuild.rs	26957	
crates/doc/src/registry.rs	47769	
crates/doc/src/registry/repository_looks.rs	6959	
crates/doc/src/registry/row_cache.rs	2159	
crates/doc/src/registry/sidebar_pins.rs	4655	
crates/doc/src/registry/sidebar_sections.rs	15612	
crates/doc/src/registry/tests.rs	75582	
crates/doc/src/schema.rs	135745	
crates/doc/src/transcript_delta.rs	42189	
crates/doc/src/voice.rs	3451	
crates/doc/src/workspace.rs	45271	
crates/doc/tests/attachments_roundtrip.rs	1443	modified
crates/doc/tests/fixtures/loro-1.13.7/initial.json	143	
crates/doc/tests/fixtures/loro-1.13.7/shallow.bin	434	
crates/doc/tests/fixtures/loro-1.13.7/snapshot.bin	487	
crates/doc/tests/fixtures/loro-1.13.7/update.bin	142	
crates/doc/tests/fixtures/loro-1.13.7/updated.json	169	
crates/doc/tests/loro_persistence.rs	1724	
crates/doc/tests/snapshot_memory.rs	2486	
crates/engine/Cargo.toml	2195	
crates/engine/build.rs	10299	modified
crates/engine/examples/doc_inspect.rs	1205	
crates/engine/examples/mcp_standalone_smoke.rs	3239	
crates/engine/examples/transcript_load_probe.rs	3155	
crates/engine/examples/workspace_search_bench.rs	4533	
crates/engine/src/acp_registry.rs	20953	
crates/engine/src/agent_accounts.rs	452555	
crates/engine/src/agent_accounts/api_keys.rs	18354	
crates/engine/src/agent_accounts/muse.rs	27270	
crates/engine/src/agent_accounts/oauth.rs	27647	
crates/engine/src/agent_accounts/pins.rs	9436	
crates/engine/src/agent_accounts/pins/tests.rs	14960	
crates/engine/src/agent_accounts/provider_tests.rs	143875	modified
crates/engine/src/agent_accounts/registry_login.rs	6337	
crates/engine/src/agent_accounts/stores.rs	49441	modified
crates/engine/src/agent_accounts/usage.rs	33834	modified
crates/engine/src/asks.rs	9174	
crates/engine/src/bots.rs	100786	
crates/engine/src/change_request_store.rs	17175	modified
crates/engine/src/change_requests.rs	43649	modified
crates/engine/src/chat_persistence.rs	62218	
crates/engine/src/commands.rs	40667	modified
crates/engine/src/commit_credit.rs	9939	
crates/engine/src/deferred.rs	6792	
crates/engine/src/delegation.rs	52661	
crates/engine/src/desktop_notify.rs	34160	
crates/engine/src/device_stats.rs	25799	modified
crates/engine/src/diff_sync.rs	62953	
crates/engine/src/diff_sync/git_status.rs	5216	
crates/engine/src/diff_sync/turn_snapshot.rs	32596	
crates/engine/src/doc_host.rs	147438	modified
crates/engine/src/doc_host_search.rs	7010	
crates/engine/src/doc_host_waiting.rs	2059	
crates/engine/src/fs_watch.rs	27060	
crates/engine/src/git_tree.rs	2423	
crates/engine/src/harness_updates.rs	254673	modified
crates/engine/src/harness_updates/compatibility.json	21	
crates/engine/src/harness_updates/compatibility.rs	7139	modified
crates/engine/src/harness_updates/ownership.rs	17339	
crates/engine/src/heap.rs	219	
crates/engine/src/home_index.rs	29836	
crates/engine/src/hosted_models.json	1569	
crates/engine/src/hosted_models.rs	17369	
crates/engine/src/hosted_models_tests.rs	16136	
crates/engine/src/http_error.rs	2275	
crates/engine/src/instance_lock.rs	9841	
crates/engine/src/keep_running.rs	5826	
crates/engine/src/lead.rs	21809	
crates/engine/src/lib.rs	38533	modified
crates/engine/src/managed.rs	72929	modified
crates/engine/src/mcp_servers/gateway.rs	10090	
crates/engine/src/mcp_servers/local_store.rs	40495	
crates/engine/src/mcp_servers/mod.rs	64291	modified
crates/engine/src/mcp_servers/oauth.rs	60067	modified
crates/engine/src/mcp_servers/pool.rs	209746	modified
crates/engine/src/mcp_servers/presets.rs	7216	modified
crates/engine/src/mcp_servers/requests.rs	21179	
crates/engine/src/memory.rs	24582	
crates/engine/src/model_catalogs.rs	68364	
crates/engine/src/plugin_agents.rs	6468	
crates/engine/src/plugins/agents.rs	67868	
crates/engine/src/plugins/agents_service_tests.rs	22061	modified
crates/engine/src/plugins/agents_tests.rs	50953	
crates/engine/src/plugins/authority_tests.rs	14268	modified
crates/engine/src/plugins/broker.rs	7042	
crates/engine/src/plugins/capability.rs	14870	
crates/engine/src/plugins/files.rs	4643	
crates/engine/src/plugins/git_service_tests.rs	29403	modified
crates/engine/src/plugins/guides.rs	3689	modified
crates/engine/src/plugins/identity_tests.rs	16718	modified
crates/engine/src/plugins/install.rs	53860	modified
crates/engine/src/plugins/lifecycle.rs	46353	
crates/engine/src/plugins/manifest.rs	23115	modified
crates/engine/src/plugins/mod.rs	272967	modified
crates/engine/src/plugins/package.rs	6726	modified
crates/engine/src/plugins/reviews.rs	3757	
crates/engine/src/plugins/scaffold.rs	5035	modified
crates/engine/src/plugins/scan.rs	19315	modified
crates/engine/src/plugins/service/commands.rs	52	
crates/engine/src/plugins/service/mod.rs	32906	modified
crates/engine/src/plugins/service/prelude.luau	9143	modified
crates/engine/src/plugins/service/tests.rs	18782	modified
crates/engine/src/plugins/service/vm.rs	33625	modified
crates/engine/src/plugins/service/vm/tests.rs	10223	modified
crates/engine/src/plugins/service_tests.rs	10868	modified
crates/engine/src/plugins/signing.rs	15159	modified
crates/engine/src/plugins/snapshot.rs	315233	modified
crates/engine/src/plugins/status.rs	35556	modified
crates/engine/src/plugins/template_packages.rs	53570	modified
crates/engine/src/plugins/templates.rs	36691	modified
crates/engine/src/plugins/tests.rs	390361	modified
crates/engine/src/plugins/themes.rs	4804	
crates/engine/src/private_file.rs	1239	
crates/engine/src/profile.rs	8233	
crates/engine/src/project_actions.rs	37175	modified
crates/engine/src/quota.rs	16237	
crates/engine/src/read_page.rs	39102	
crates/engine/src/registry.rs	75602	modified
crates/engine/src/repos.rs	116736	modified
crates/engine/src/routines.rs	11941	
crates/engine/src/rpc.rs	261599	modified
crates/engine/src/rpc/agent_gate.rs	48691	
crates/engine/src/rpc/bots.rs	10192	
crates/engine/src/rpc/device_stats.rs	655	
crates/engine/src/rpc/lead_approvals.rs	22806	
crates/engine/src/rpc/lead_chat.rs	12650	
crates/engine/src/rpc/voice_chat.rs	6826	
crates/engine/src/rpc/voice_remote.rs	7210	
crates/engine/src/run_journal.rs	44449	
crates/engine/src/self_schedule.rs	10639	
crates/engine/src/session_activity.rs	10753	
crates/engine/src/sessions.rs	450266	modified
crates/engine/src/showing.rs	6435	modified
crates/engine/src/source_control.rs	179187	modified
crates/engine/src/source_control_review_threads.rs	5325	
crates/engine/src/spaces.rs	21826	modified
crates/engine/src/task_work.rs	21944	
crates/engine/src/terminals.rs	55518	modified
crates/engine/src/terminals/program_status.rs	17193	
crates/engine/src/terminals/replies.rs	5235	
crates/engine/src/terminals/windows.rs	15000	
crates/engine/src/titles.rs	17956	modified
crates/engine/src/tool_output.rs	19871	
crates/engine/src/transcript_history.rs	10404	modified
crates/engine/src/update_trial.rs	5208	
crates/engine/src/uploads.rs	62662	
crates/engine/src/voice.rs	10299	
crates/engine/src/voice/remote.rs	19532	
crates/engine/src/warm_start.rs	18949	modified
crates/engine/src/workspace_files.rs	131011	modified
crates/engine/src/workspace_files/mutations.rs	35374	modified
crates/engine/src/workspace_host.rs	57364	
crates/engine/src/workspace_search.rs	45980	
crates/engine/src/worktree_settings.rs	10376	modified
crates/engine/tests/acp_lifecycle.rs	5651	modified
crates/engine/tests/acp_registry_rpc.rs	11350	
crates/engine/tests/adapter_chaos_live.rs	49114	modified
crates/engine/tests/agent_commands.rs	2529	modified
crates/engine/tests/agent_lifecycle.rs	34522	modified
crates/engine/tests/agents_die_with_engine.rs	8633	modified
crates/engine/tests/antigravity_live.rs	24376	modified
crates/engine/tests/born_chat2_race.rs	5810	modified
crates/engine/tests/bots.rs	16201	
crates/engine/tests/codex_catalog.rs	2043	
crates/engine/tests/codex_login_resolution.rs	4915	
crates/engine/tests/codex_login_resolver.rs	1370	
crates/engine/tests/create_chat_reply.rs	1924	
crates/engine/tests/cursor_live.rs	12337	modified
crates/engine/tests/delegation.rs	32153	modified
crates/engine/tests/delete_ends_run.rs	11626	modified
crates/engine/tests/diff_sync_churn.rs	17645	
crates/engine/tests/e2e.rs	132369	modified
crates/engine/tests/fixtures/fake-registry-login.py	1538	
crates/engine/tests/github_cli_login_shell.rs	3149	modified
crates/engine/tests/killed_turn.rs	16817	modified
crates/engine/tests/launch_agents.rs	9688	modified
crates/engine/tests/lead.rs	70774	modified
crates/engine/tests/local_first.rs	5861	
crates/engine/tests/local_requests.rs	7984	modified
crates/engine/tests/m5_repos_diffs_terminals.rs	89616	modified
crates/engine/tests/m5c_accounts_uploads_titles.rs	49453	modified
crates/engine/tests/message_queue.rs	76013	
crates/engine/tests/misc/claude_subagents.rs	10462	modified
crates/engine/tests/misc/codex_subagents.rs	7568	modified
crates/engine/tests/misc/local_profiles.rs	7473	
crates/engine/tests/misc/main.rs	107	
crates/engine/tests/misc/omp_resume.rs	8226	modified
crates/engine/tests/misc/osc7501.rs	8680	modified
crates/engine/tests/misc/pi_resume.rs	4915	modified
crates/engine/tests/previews.rs	2481	modified
crates/engine/tests/project_action_commands.rs	4344	
crates/engine/tests/projectless.rs	12932	modified
crates/engine/tests/provider_switch.rs	24472	modified
crates/engine/tests/provider_switch_live.rs	5532	modified
crates/engine/tests/queue_attachments.rs	16024	modified
crates/engine/tests/queue_order_live.rs	11021	modified
crates/engine/tests/queued_attachments.rs	12301	modified
crates/engine/tests/registry_login.rs	3357	
crates/engine/tests/restart_hook.rs	984	
crates/engine/tests/restart_resume.rs	45189	modified
crates/engine/tests/rich_composer_delivery.rs	19782	modified
crates/engine/tests/run_recovery.rs	41079	modified
crates/engine/tests/runtime_survival.rs	28328	modified
crates/engine/tests/runtime_survival_live.rs	26119	modified
crates/engine/tests/self_continued_quiesce.rs	8202	modified
crates/engine/tests/side_chats.rs	35726	modified
crates/engine/tests/steer_now.rs	69868	modified
crates/engine/tests/steer_now_live.rs	8423	modified
crates/engine/tests/steer_tool_live.rs	7588	modified
crates/engine/tests/steering_live.rs	8609	modified
crates/engine/tests/subagent_idle_reap.rs	9026	modified
crates/engine/tests/task_outcome.rs	9584	modified
crates/engine/tests/terminal_query_order.rs	6548	
crates/engine/tests/transcript_salvage.rs	3687	
crates/engine/tests/turn_quiesce.rs	12877	modified
crates/engine/tests/unarchive_on_send.rs	5298	modified
crates/engine/tests/voice_runtime.rs	10974	
crates/engine/tests/warm_start.rs	28367	modified
crates/engine/tests/workspace_files.rs	32724	
crates/engine/tests/workspace_rows.rs	24441	modified
crates/engine/tests/worktree_on_run.rs	19544	modified
crates/harness/Cargo.toml	1842	
crates/harness/README.md	7556	
crates/harness/examples/antigravity_acp_probe.rs	4486	
crates/harness/examples/codex_models_probe.rs	629	
crates/harness/examples/cursor_models_probe.rs	485	
crates/harness/examples/cursor_stability_probe.rs	25477	
crates/harness/examples/cursor_steering_probe.rs	4548	
crates/harness/examples/devin_models_probe.rs	2542	
crates/harness/examples/grok_subagent_probe.rs	3443	
crates/harness/examples/opencode_models_probe.rs	755	
crates/harness/examples/opencode_subagent_probe.rs	3442	
crates/harness/examples/opencode_turn_probe.rs	5215	
crates/harness/examples/steering_probe.rs	6091	
crates/harness/src/access.rs	5960	
crates/harness/src/acp/antigravity_eligibility.rs	8497	
crates/harness/src/acp/antigravity_paths.rs	6030	
crates/harness/src/acp/ccpa_thoughts.rs	35115	
crates/harness/src/acp/devin_models.rs	25867	
crates/harness/src/acp/hermes_names.rs	20285	
crates/harness/src/acp/mod.rs	428704	modified
crates/harness/src/acp/normalize.rs	53333	
crates/harness/src/acp/permission.rs	11223	
crates/harness/src/acp/subagent.rs	20499	
crates/harness/src/acp/subagent_devin.rs	10857	
crates/harness/src/acp/system_message.rs	10457	
crates/harness/src/acp_registry.rs	48113	modified
crates/harness/src/adapter_install.rs	37359	modified
crates/harness/src/agent_ports.rs	1168	
crates/harness/src/approval.rs	7207	
crates/harness/src/archive_install.rs	32725	
crates/harness/src/background.rs	15089	
crates/harness/src/bounded_file.rs	6273	
crates/harness/src/catalog.rs	19968	
crates/harness/src/catalog_env.rs	1903	
crates/harness/src/catalog_failure.rs	5557	
crates/harness/src/claude/background.rs	18711	
crates/harness/src/claude/catalog.rs	33665	
crates/harness/src/claude/discovery.rs	7892	
crates/harness/src/claude/fork_tail.rs	3257	
crates/harness/src/claude/mcp_config.rs	15532	
crates/harness/src/claude/mod.rs	117433	modified
crates/harness/src/claude/normalize.rs	131233	
crates/harness/src/claude/refresh_lock.rs	10271	
crates/harness/src/claude/testdata/initialize-models-2.1.322.json	5600	
crates/harness/src/claude/testdata/initialize-models-2.1.354.json	2276	
crates/harness/src/claude/wire.rs	24056	modified
crates/harness/src/code_signature.rs	10999	
crates/harness/src/codex/catalog.rs	6833	
crates/harness/src/codex/elicitation.rs	13471	
crates/harness/src/codex/mod.rs	174780	modified
crates/harness/src/codex/normalize.rs	62222	
crates/harness/src/codex/npm_repair.rs	14362	
crates/harness/src/codex/realtime.rs	27343	
crates/harness/src/codex/realtime_host.rs	81	
crates/harness/src/codex/recovery.rs	13489	
crates/harness/src/codex/subagents.rs	7673	
crates/harness/src/cursor/catalog.rs	1371	
crates/harness/src/cursor/mod.rs	45294	modified
crates/harness/src/cursor/shim.mjs	27756	modified
crates/harness/src/cursor/state.rs	4210	modified
crates/harness/src/executable.rs	52456	
crates/harness/src/install.rs	24650	
crates/harness/src/jsonl_tail.rs	1960	
crates/harness/src/jsonrpc.rs	21774	
crates/harness/src/lib.rs	41603	modified
crates/harness/src/lossy_lines.rs	2491	
crates/harness/src/mock.rs	55601	
crates/harness/src/model_context.rs	60813	modified
crates/harness/src/muse/account.rs	11310	
crates/harness/src/muse/catalog.rs	4878	
crates/harness/src/muse/host.rs	7208	modified
crates/harness/src/muse/mod.rs	8908	
crates/harness/src/muse/normalize.rs	21304	modified
crates/harness/src/muse/rpc.rs	10141	
crates/harness/src/muse/session.rs	39481	modified
crates/harness/src/omp/PROTOCOL.md	5687	
crates/harness/src/omp/catalog.rs	6112	
crates/harness/src/omp/mod.rs	38681	
crates/harness/src/omp/sessions.rs	8151	modified
crates/harness/src/opencode/credentials.rs	18084	modified
crates/harness/src/opencode/mod.rs	203765	modified
crates/harness/src/opencode/tests.rs	148824	modified
crates/harness/src/pi/PROTOCOL.md	3098	
crates/harness/src/pi/catalog.rs	6608	
crates/harness/src/pi/mcp.mjs	9663	modified
crates/harness/src/pi/mcp.rs	5601	modified
crates/harness/src/pi/mod.rs	48520	modified
crates/harness/src/pi/normalize.rs	14624	modified
crates/harness/src/pi/rpc.rs	17206	
crates/harness/src/pi/sessions.rs	12889	modified
crates/harness/src/pi/ui.rs	13723	
crates/harness/src/process.rs	58335	
crates/harness/src/process/cmd_shim.rs	9435	
crates/harness/src/process/owned.rs	5904	
crates/harness/src/process/registry.rs	29160	modified
crates/harness/src/process/windows/command.rs	15345	
crates/harness/src/process/windows/escrow.rs	3591	
crates/harness/src/process/windows/mod.rs	9159	
crates/harness/src/process/windows/stdio.rs	2324	
crates/harness/src/process/windows/tests.rs	18528	
crates/harness/src/scratch.rs	4387	
crates/harness/src/shell_env.rs	42936	modified
crates/harness/src/skills.rs	34867	
crates/harness/src/windows_process.rs	7471	
crates/harness/tests/acp.rs	256810	modified
crates/harness/tests/acp_quiet.rs	10268	modified
crates/harness/tests/acp_registry.rs	5502	
crates/harness/tests/acp_registry_live.rs	6712	modified
crates/harness/tests/acp_registry_sign_in.rs	8993	
crates/harness/tests/acp_stall.rs	15370	modified
crates/harness/tests/acp_tool_fixture.rs	6306	modified
crates/harness/tests/claude.rs	90355	modified
crates/harness/tests/claude_refresh_lock.rs	4382	modified
crates/harness/tests/codex.rs	99017	modified
crates/harness/tests/codex_availability.rs	2812	
crates/harness/tests/cursor.rs	26708	modified
crates/harness/tests/cursor_shim.rs	42952	modified
crates/harness/tests/fixtures/acp-lifecycle.py	3752	
crates/harness/tests/fixtures/claude/live-2.1.228-background-subagent.jsonl	57062	
crates/harness/tests/fixtures/claude/live-2.1.310-foreground-subagent-forwarded.jsonl	25222	
crates/harness/tests/fixtures/claude/live-2.1.310-forked-skill.jsonl	46527	
crates/harness/tests/fixtures/claude/live-2.1.310-typed-fork-slow-steps-transcript.jsonl	13530	
crates/harness/tests/fixtures/claude/live-2.1.310-typed-fork-slow-steps.jsonl	14334	
crates/harness/tests/fixtures/claude/live-2.1.310-typed-forked-command.jsonl	19019	
crates/harness/tests/fixtures/codex/child-identity.jsonl	1942	
crates/harness/tests/fixtures/codex/live-0.146.1-multi-agent.jsonl	47157	
crates/harness/tests/fixtures/codex/v1-subagents.jsonl	2612	
crates/harness/tests/fixtures/codex/v2-lifecycle.jsonl	4140	
crates/harness/tests/fixtures/codex/voice-0.159.0.json	13463	
crates/harness/tests/fixtures/cursor-auth-clock.mjs	835	
crates/harness/tests/fixtures/cursor-steering-peer.mjs	936	
crates/harness/tests/fixtures/cursor-stress-proxy.py	566	
crates/harness/tests/fixtures/fake-acp-tool.py	6352	
crates/harness/tests/fixtures/fake-acp.sh	24833	modified
crates/harness/tests/fixtures/fake-antigravity-acp.sh	7282	
crates/harness/tests/fixtures/fake-antigravity-auth-path.sh	701	
crates/harness/tests/fixtures/fake-claude-models.py	577	
crates/harness/tests/fixtures/fake-claude.sh	45037	modified
crates/harness/tests/fixtures/fake-codex-voice-host.py	2387	
crates/harness/tests/fixtures/fake-codex-voice-native.py	4927	
crates/harness/tests/fixtures/fake-codex-voice.py	1483	
crates/harness/tests/fixtures/fake-codex.sh	45674	modified
crates/harness/tests/fixtures/fake-cursor-sdk.mjs	9518	
crates/harness/tests/fixtures/fake-cursor-shim.sh	7094	modified
crates/harness/tests/fixtures/fake-devin-auth.sh	1003	
crates/harness/tests/fixtures/fake-fx.py	2853	
crates/harness/tests/fixtures/fake-hardened-acp.py	4746	
crates/harness/tests/fixtures/fake-lifecycle-acp.sh	3271	
crates/harness/tests/fixtures/fake-omp-rpc.py	3411	
crates/harness/tests/fixtures/fake-pi-rpc.py	2158	
crates/harness/tests/fixtures/fake-registry-signin.py	5656	
crates/harness/tests/fixtures/fake-robust-acp.py	3977	
crates/harness/tests/fixtures/muse/crash.ndjson	912	
crates/harness/tests/fixtures/muse/fake-muse.py	3371	
crates/harness/tests/fixtures/muse/interrupt.ndjson	5363	
crates/harness/tests/fixtures/muse/models.json	388	
crates/harness/tests/fixtures/muse/permission-staged.ndjson	17451	
crates/harness/tests/fixtures/muse/permission.ndjson	26652	
crates/harness/tests/fixtures/muse/question-dismissed.ndjson	2077	
crates/harness/tests/fixtures/muse/question.ndjson	2074	
crates/harness/tests/fixtures/muse/refused.ndjson	719	
crates/harness/tests/fixtures/muse/resume-missing.ndjson	1415	
crates/harness/tests/fixtures/muse/resume.ndjson	1338	
crates/harness/tests/fixtures/muse/simple.ndjson	8520	
crates/harness/tests/fixtures/muse/subagent.ndjson	18257	
crates/harness/tests/fixtures/native_agent.rs	6966	
crates/harness/tests/fixtures/omp-rpc-probe.ts	5006	
crates/harness/tests/fixtures/omp_rpc.rs	21705	
crates/harness/tests/fixtures/pi-mcp-test.mjs	5485	modified
crates/harness/tests/fixtures/pi-rpc-probe.ts	3562	
crates/harness/tests/fixtures/pi-slow-model.ts	748	
crates/harness/tests/fixtures/pi_rpc.rs	14628	
crates/harness/tests/managed_install.rs	2869	modified
crates/harness/tests/managed_install_failure.rs	2367	modified
crates/harness/tests/misc/acp_hardening.rs	9445	modified
crates/harness/tests/misc/claude_availability.rs	2190	
crates/harness/tests/misc/claude_models.rs	4023	
crates/harness/tests/misc/main.rs	126	
crates/harness/tests/misc/model_catalog.rs	10861	
crates/harness/tests/misc/model_refresh.rs	2748	
crates/harness/tests/misc/pi_mcp.rs	641	
crates/harness/tests/misc/run_env.rs	3466	modified
crates/harness/tests/muse.rs	25266	modified
crates/harness/tests/muse_account_live.rs	7732	modified
crates/harness/tests/omp_live.rs	21022	modified
crates/harness/tests/omp_rpc.rs	37662	modified
crates/harness/tests/opencode.rs	55923	modified
crates/harness/tests/pi_live.rs	12742	modified
crates/harness/tests/pi_rpc.rs	30591	modified
crates/harness/tests/real_acp_lifecycle.rs	5032	modified
crates/harness/tests/real_quiet_survey.rs	7957	modified
crates/harness/tests/shell_env_resolution.rs	2604	
crates/harness/tests/windows_native.rs	23223	modified
crates/launch/Cargo.toml	428	
crates/launch/src/lib.rs	8262	
crates/mcp/Cargo.toml	832	
crates/mcp/src/arbor.rs	34490	renamed
crates/mcp/src/cli.rs	76794	modified
crates/mcp/src/http.rs	98753	modified
crates/mcp/src/http_tests.rs	53028	modified
crates/mcp/src/jsonrpc.rs	33411	modified
crates/mcp/src/lib.rs	1439	modified
crates/mcp/src/pool.rs	7492	
crates/mcp/src/proxy.rs	69257	
crates/mcp/src/tools.rs	195046	modified
crates/mcp/src/tools/bot.rs	6658	modified
crates/mcp/src/tools/commands.rs	12807	modified
crates/mcp/src/tools/delegation.rs	16086	modified
crates/mcp/src/tools/lead.rs	72173	modified
crates/mcp/src/tools/lead_bots.rs	38380	modified
crates/mcp/src/tools/mcp_servers.rs	18651	modified
crates/mcp/src/tools/plugins.rs	59433	modified
crates/mcp/src/tools/themes.rs	15388	modified
crates/mcp/src/transcript.rs	13593	
crates/notify/Cargo.toml	378	
crates/notify/src/lib.rs	22323	modified
crates/notify/src/links.rs	3450	modified
crates/orb/Cargo.toml	145	
crates/orb/src/animator.rs	8528	
crates/orb/src/engine/braid.rs	2142	
crates/orb/src/engine/concepts.rs	7090	
crates/orb/src/engine/core.rs	4414	
crates/orb/src/engine/lattice.rs	9760	
crates/orb/src/engine/mod.rs	2074	
crates/orb/src/engine/morph.rs	4244	
crates/orb/src/engine/orbits.rs	3014	
crates/orb/src/engine/profiles.rs	10835	
crates/orb/src/engine/ribbon.rs	3677	
crates/orb/src/engine/web.rs	4564	
crates/orb/src/lib.rs	301	
crates/orb/src/motion.rs	4574	
crates/orb/src/presets.rs	9123	
crates/orb/src/types.rs	4498	
crates/orb/tests/geometry.rs	9410	
crates/plugin-guard/Cargo.toml	414	modified
crates/plugin-guard/src/commands.rs	26041	
crates/plugin-guard/src/commands/tests.rs	17498	
crates/plugin-guard/src/lib.rs	45	
crates/plugin-guard/src/net.rs	14544	
crates/plugin-guard/src/path.rs	4580	
crates/preview-label/Cargo.toml	269	modified
crates/preview-label/src/lib.rs	8761	
crates/preview/Cargo.toml	949	
crates/preview/src/catalog.rs	16880	modified
crates/preview/src/discovery.rs	69775	modified
crates/preview/src/lib.rs	139	
crates/preview/src/mux.rs	16339	
crates/preview/src/pages.rs	4268	
crates/preview/src/proxy.rs	12156	
crates/preview/src/service.rs	30345	modified
crates/preview/tests/discovery.rs	14046	modified
crates/preview/tests/misc/main.rs	26	
crates/preview/tests/misc/proxy.rs	14870	modified
crates/preview/tests/misc/transport.rs	3095	
crates/proto/Cargo.toml	276	
crates/proto/src/agent.rs	62941	modified
crates/proto/src/agent_messages.rs	7799	modified
crates/proto/src/annotation.rs	12175	modified
crates/proto/src/attachment_mentions.rs	9869	modified
crates/proto/src/bots.rs	6171	
crates/proto/src/change_request_assessment.rs	14118	
crates/proto/src/chat_mentions.rs	4956	modified
crates/proto/src/delegation.rs	61705	modified
crates/proto/src/device_paths.rs	4822	
crates/proto/src/entities.rs	71905	modified
crates/proto/src/file_mentions.rs	5676	modified
crates/proto/src/invocation.rs	21539	modified
crates/proto/src/lead.rs	4914	
crates/proto/src/lib.rs	1293	
crates/proto/src/mcp.rs	13332	
crates/proto/src/motion.rs	5612	
crates/proto/src/plan_usage.rs	10474	modified
crates/proto/src/preview.rs	1840	modified
crates/proto/src/program_status.rs	1657	
crates/proto/src/projectless.rs	2172	
crates/proto/src/providers.rs	10473	
crates/proto/src/redact.rs	34806	
crates/proto/src/run_errors.rs	5601	
crates/proto/src/sidebar_pins.rs	12071	
crates/proto/src/view.rs	33903	
crates/proto/src/voice.rs	6705	
crates/proto/src/voice/remote.rs	5162	
crates/proto/src/workspace.rs	4717	
crates/rpc/Cargo.toml	558	
crates/rpc/examples/idle_rig.rs	12805	
crates/rpc/examples/package_smoke.rs	6660	
crates/rpc/examples/rpc_probe.rs	1888	
crates/rpc/src/caller.rs	706	
crates/rpc/src/client.rs	14573	
crates/rpc/src/ipc_auth.rs	8580	modified
crates/rpc/src/lib.rs	42442	modified
crates/rpc/src/server.rs	15106	
crates/rpc/src/ws.rs	2663	
crates/store/Cargo.toml	491	
crates/store/examples/doc_surgery.rs	5470	
crates/store/src/jobs.rs	4717	
crates/store/src/lib.rs	257	
crates/store/src/net_path.rs	1722	modified
crates/store/src/store.rs	105047	
crates/store/src/store_recovery.rs	6710	
crates/store/src/wake.rs	4238	
crates/store/tests/store_recovery.rs	6039	
crates/theme/Cargo.toml	385	
crates/theme/src/bin/zeron-theme-import.rs	1766	
crates/theme/src/builtins.rs	49406	modified
crates/theme/src/catalog.rs	53273	modified
crates/theme/src/lib.rs	23798	modified
crates/theme/src/library.rs	29699	
crates/theme/src/luau_data.rs	6147	
crates/theme/src/vscode.rs	54824	modified
crates/update/Cargo.toml	657	
crates/update/src/channel.rs	12234	
crates/update/src/desktop.rs	2206	
crates/update/src/lib.rs	236676	modified
crates/update/src/transaction.rs	63540	modified
crates/update/src/windows.rs	258412	modified
crates/update/tests/update_transaction.rs	35671	
crates/visual-gpu/Cargo.toml	466	
crates/visual-gpu/examples/render_shader.rs	2564	
crates/visual-gpu/src/lib.rs	6756	
crates/visual-gpu/src/scene.rs	64434	
crates/visual-gpu/src/shader.rs	31647	
crates/visual-gpu/src/textures.rs	10382	
crates/visual-gpu/tests/mandelbulb.glsl	1762	
crates/visual/Cargo.toml	720	
crates/visual/src/assets.rs	1921	
crates/visual/src/draw.rs	14010	
crates/visual/src/image.rs	2834	
crates/visual/src/lib.rs	19027	
crates/visual/src/model.rs	17615	
crates/visual/src/node.rs	38095	
crates/visual/src/prelude.luau	1343	
crates/visual/src/raster.rs	23772	
crates/visual/src/scene.rs	48993	
crates/visual/src/shader.rs	8123	modified
crates/visual/src/style.rs	6128	
crates/visual/src/tests.rs	15915	
crates/voice-media/Cargo.toml	408	
crates/voice-media/src/lib.rs	23323	
crates/voice-session/Cargo.toml	494	
crates/voice-session/src/lib.rs	21963	
crates/voice-session/src/view.rs	15641	
crates/voice/Cargo.toml	780	
crates/voice/NOTICE.md	4967	
crates/voice/examples/verify.rs	1119	
crates/voice/models.json	2738	
crates/voice/samples/alba.wav	141588	
crates/voice/samples/bryce.wav	142100	
crates/voice/samples/cori.wav	122132	
crates/voice/samples/jessica.wav	166164	
crates/voice/samples/joe.wav	149780	
crates/voice/samples/john.wav	158484	
crates/voice/samples/kristin.wav	132372	
crates/voice/samples/norman.wav	179988	
crates/voice/samples/pierre.wav	176916	
crates/voice/samples/siwis.wav	148756	
crates/voice/src/call.rs	10321	
crates/voice/src/call_tests.rs	10370	
crates/voice/src/cloud.rs	24093	
crates/voice/src/cloud_tests.rs	12973	
crates/voice/src/draft.rs	11996	
crates/voice/src/ear.rs	11077	
crates/voice/src/ear_tests.rs	5321	
crates/voice/src/fetch.rs	10589	
crates/voice/src/lib.rs	41446	
crates/voice/src/model_tests.rs	5050	
crates/voice/src/resample.rs	4962	
crates/voice/src/session_tests.rs	22968	
crates/voice/src/speaking.rs	30991	
crates/voice/src/speaking_tests.rs	13447	
crates/voice/src/words.rs	10323	modified
crates/voice/testdata/README.md	605	
crates/voice/testdata/en-fleurs-1548.wav	209358	
crates/voice/testdata/fr-fleurs-1570.wav	192078	
crates/voice/voices.json	10544	
crates/zatex/Cargo.toml	312	
crates/zatex/examples/bench.rs	1722	
crates/zatex/examples/sheet.rs	6291	
crates/zatex/fonts/Euler-Math.otf	438432	
crates/zatex/fonts/FiraMath-Regular.otf	179840	
crates/zatex/fonts/GUST-FONT-LICENSE.txt	1456	
crates/zatex/fonts/LibertinusMath-Regular.otf	588848	
crates/zatex/fonts/NewCMMath-Book.otf	1432068	
crates/zatex/fonts/OFL-EulerMath.txt	4504	
crates/zatex/fonts/OFL-FiraMath.txt	4367	
crates/zatex/fonts/OFL-LibertinusMath.txt	4426	
crates/zatex/fonts/OFL-STIXTwoMath.txt	4882	
crates/zatex/fonts/STIXTwoMath-Regular.otf	838652	
crates/zatex/fonts/texgyrepagella-math.otf	601220	
crates/zatex/src/ast.rs	2692	
crates/zatex/src/bundled.rs	4665	
crates/zatex/src/font.rs	20311	
crates/zatex/src/layout.rs	41967	
crates/zatex/src/lib.rs	11217	
crates/zatex/src/parse.rs	37009	
crates/zatex/src/symbols.rs	13958	
crates/zatex/src/tests.rs	19832	
crates/zatex/src/unicode.rs	4998	
dist/README.md	5031	modified
dist/arbor.desktop	324	
dist/arbor.png	36546	
dist/arbor.svg	593	
dist/macos/Arbor.entitlements	385	
dist/macos/Arbor.icon/Assets/mark.svg	443	
dist/macos/Arbor.icon/icon.json	1725	
dist/macos/Info-unbundled.plist	431	
dist/macos/Info.plist	1987	modified
dist/macos/dmg-background.png	22764	
dist/macos/dmg-background@2x.png	82723	
dist/macos/icon-1024.png	33095	
dist/voice/Codex-LICENSE.txt	10926	
dist/voice/README.md	1557	
dist/windows/README.md	676	
dist/windows/arbor.ico	18712	
dist/windows/arbor.iss	4053	modified
dist/windows/arbor.rc	19	
docs/adr/0001-hard-fork-of-zeron.md	622	
docs/adr/0002-local-voice-with-subscription-brain.md	1441	
docs/adr/0003-custom-themes-compile-to-resolved-families.md	2588	
docs/adr/0004-separate-surface-preference-from-theme-selection.md	799	
docs/adr/0005-one-access-level.md	2669	
docs/adr/0006-one-saved-request.md	2750	
docs/agents/domain.md	2042	
docs/agents/issue-tracker.md	5299	
docs/agents/triage-labels.md	1057	
docs/appshots.md	4296	
docs/background-processes.md	5810	
docs/context-usage.md	2575	
docs/delegation.md	6561	
docs/design/desktop-parakeet-v3.md	2275	
docs/design/main-screen.png	573323	
docs/design/model-panel.png	138432	
docs/design/settings.png	544651	
docs/file-tree-interactions.md	8490	
docs/harness-skill-completion.md	5990	
docs/image-preview.md	12378	
docs/markdown-preview.md	15522	
docs/mcp.md	29364	
docs/memory-plan.md	11252	
docs/omp.md	3865	
docs/pi.md	4236	
docs/plans/coppice-themes-reprise.md	11181	
docs/plans/future-ideas.md	1576	
docs/preview-networking.md	4972	
docs/reference/browser-annotations.md	5259	
docs/reference/browser-profiles.md	6620	
docs/reference/ci.md	817	
docs/reference/desktop-dictation.md	17105	
docs/reference/linux-browser.md	1445	
docs/reference/message-queue.md	5037	
docs/reference/project-actions.md	4963	
docs/reference/windows-development.md	6101	
docs/syntax-highlighting.md	2945	
docs/theme-system.md	8131	
docs/todo-panel.md	5065	
docs/transcript-browser-links.md	6430	
rust-toolchain.toml	66	
scripts/build-linux-dev.sh	2064	
scripts/ci/apt-install.sh	1816	
scripts/ci/build-zgx-cli.sh	691	
scripts/ci/guarded.sh	1424	
scripts/ci/install-nextest.sh	643	
scripts/ci/nextest.toml	915	
scripts/ci/screenshot.ps1	531	
scripts/ci/test-core.sh	1133	
scripts/ci/test-zgx.sh	2684	
scripts/ci/zgx-known-failures.txt	597	
scripts/crate-licenses.py	2843	modified
scripts/dmg-background.py	6579	
scripts/generate-appshot-sound.py	2280	
scripts/generate-notification-sounds.py	3230	
scripts/install.sh	11340	
scripts/macos-app-icon.sh	939	
scripts/make-app-icons.py	2694	modified
scripts/package-linux.sh	19607	modified
scripts/package-voice-runtime.py	6744	
scripts/package-windows.ps1	18913	modified
scripts/package-zgx-macos.sh	11035	modified
scripts/test-linux-desktop-entry.sh	30098	
scripts/test-windows-installer.ps1	5440	
scripts/tests/test_voice_packaging.py	7758	
scripts/tests/test_voice_remote.py	10423	
scripts/tests/voice_remote_fixture.py	4323	
apps/zgx/target/.rustc_info.json	1263	ignored
apps/zgx/target/CACHEDIR.TAG	177	ignored
apps/zgx/target/debug/	0	ignored
apps/zgx/target/tmp/	0	ignored
target/.rustc_info.json	3074	ignored
target/CACHEDIR.TAG	177	ignored
target/debug/	0	ignored
target/tmp/	0	ignored]],
	images = {
		["apps/zgx/plugins-dev/composer-cat/art/cat-blink.png"] = { 28, 24 },
		["apps/zgx/plugins-dev/composer-cat/art/cat-ear.png"] = { 28, 24 },
		["apps/zgx/plugins-dev/composer-cat/art/cat-idle.png"] = { 28, 24 },
		["apps/zgx/plugins-dev/composer-cat/art/cat-tail-out.png"] = { 28, 24 },
		["apps/zgx/plugins-dev/composer-cat/art/cat-tail-over.png"] = { 28, 24 },
		["apps/zgx/ui/assets/art/plate-1-night.jpg"] = { 2100, 700 },
		["apps/zgx/ui/assets/art/plate-2-bluehour.jpg"] = { 2100, 700 },
		["apps/zgx/ui/assets/art/plate-3-sunrise.jpg"] = { 2100, 700 },
		["apps/zgx/ui/assets/composer/shell.png"] = { 868, 617 },
		["apps/zgx/ui/assets/composer/transcript.png"] = { 868, 617 },
		["apps/zgx/ui/assets/favicons/arbor.png"] = { 64, 64 },
		["apps/zgx/ui/assets/favicons/flint.png"] = { 64, 64 },
		["apps/zgx/ui/assets/favicons/ios.png"] = { 64, 64 },
		["apps/zgx/ui/assets/favicons/marigold.png"] = { 64, 64 },
		["apps/zgx/ui/assets/favicons/zgx.png"] = { 64, 64 },
		["apps/zgx/ui/assets/icons/antigravity-mark.png"] = { 128, 128 },
		["apps/zgx/ui/assets/lead/faces.png"] = { 1920, 384 },
		["apps/zgx/ui/assets/lightbox/pixels.png"] = { 1200, 800 },
		["apps/zgx/ui/assets/lightbox/tall.png"] = { 520, 1800 },
		["apps/zgx/ui/assets/pictures/circles.png"] = { 2400, 600 },
		["apps/zgx/ui/assets/pictures/tiny.png"] = { 24, 24 },
		["apps/zgx/ui/assets/pictures/wide.png"] = { 2400, 360 },
		["assets/file-icons/files/nuxt.png"] = { 24, 24 },
		["dist/arbor.png"] = { 1024, 1024 },
		["dist/macos/dmg-background.png"] = { 660, 400 },
		["dist/macos/dmg-background@2x.png"] = { 1320, 800 },
		["dist/macos/icon-1024.png"] = { 1024, 1024 },
		["docs/design/main-screen.png"] = { 1348, 938 },
		["docs/design/model-panel.png"] = { 1348, 938 },
		["docs/design/settings.png"] = { 1348, 938 },
	},
	texts = {
		[".gitignore"] = [[
/target
**/*.rs.bk
/ignore/
*.pdb
.DS_Store
.env
.env.local
node_modules
build/
.agents
.claude
CLAUDE.md
/scripts/**/__pycache__/
]],
		["AGENTS.md"] = [[
# AGENTS.md

Guidelines for human and AI contributors working on **Arbor**.

## Repository overview

- **Engine & CLI workspace** (`Cargo.toml`): `apps/arbor` (`arbor`, `arbor-engine`) and `crates/*` (`arbor-*`, `zatex`).
- **Desktop app** (`apps/zgx/Cargo.toml`): `arbor-desktop` built on the external [`zgx`](https://github.com/zeronsh/zgx) runtime with Luau UI in `apps/zgx/ui/`.
- **Packaging**: `dist/` (Linux `.desktop`, macOS `.plist`/`.icon`, Windows Inno Setup) and `scripts/package-*.{sh,ps1}`.

## Essential commands

```bash
# Check workspace
cargo check --locked --workspace --features arbor-harness/native-fixture

# Engine & core tests
scripts/ci/test-core.sh -p arbor --test background_engine --test cli --test e2e --test update_transaction

# Desktop app tests
scripts/ci/test-zgx.sh rust
scripts/ci/test-zgx.sh tests
```

## Agent skills & conventions

### Issue tracker

Issues and specs live in GitHub Issues on `valthvn/arbor`, via the `gh` CLI. See `docs/agents/issue-tracker.md`.

### Triage labels

The five canonical triage roles, each using its default label name. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: one `GLOSSARY.md` and `docs/adr/` at the repo root. Read them before introducing new domain concepts or changing architecture. See `docs/agents/domain.md`.
]],
		["Cargo.toml"] = [[
[workspace]
resolver = "2"
members = [
    "crates/voice",
    "crates/voice-media",
    "crates/voice-session",
    "crates/orb",
    "crates/theme",
    "crates/proto",
    "crates/preview",
    "crates/preview-label",
    "crates/doc",
    "crates/store",
    "crates/harness",
    "crates/engine",
    "crates/rpc",
    "crates/update",
    "crates/cli",
    "crates/launch",
    "crates/notify",
    "crates/mcp",
    "crates/visual",
    "crates/visual-gpu",
    "crates/zatex",
    "crates/plugin-guard",
    "apps/arbor",
]

[workspace.package]
version = "0.3.39"
edition = "2024"
license = "MIT"
publish = false

[workspace.dependencies]
arbor-voice-session = { path = "crates/voice-session" }
arbor-orb = { path = "crates/orb" }
arbor-voice-media = { path = "crates/voice-media" }
arbor-proto = { path = "crates/proto" }
arbor-preview = { path = "crates/preview" }
arbor-preview-label = { path = "crates/preview-label" }
arbor-doc = { path = "crates/doc" }
arbor-store = { path = "crates/store" }
arbor-harness = { path = "crates/harness" }
arbor-engine = { path = "crates/engine" }
arbor-rpc = { path = "crates/rpc" }
arbor-update = { path = "crates/update" }
arbor-cli = { path = "crates/cli" }
arbor-launch = { path = "crates/launch" }
arbor-notify = { path = "crates/notify" }
arbor-theme = { path = "crates/theme" }
arbor-mcp = { path = "crates/mcp" }
arbor-visual = { path = "crates/visual" }
arbor-plugin-guard = { path = "crates/plugin-guard" }

loro = "1.17"

similar = "2"

tokio = { version = "1", features = ["full"] }
tokio-util = "0.7"
libc = "0.2"
gethostname = "1"
tokio-tungstenite = { version = "0.24", features = ["rustls-tls-webpki-roots"] }
futures = "0.3"
async-trait = "0.1"

serde = { version = "1", features = ["derive"] }
serde_json = "1"
json5 = "0.4"
deser-hjson = "2.2"
plist = "1"
uuid = { version = "1", features = ["v4", "serde"] }

rusqlite = { version = "0.32", features = ["bundled"] }

# Pinned to mimalloc v2: v3.3.2 retains transient streaming/render churn as permanent RSS on macOS.
mimalloc = { version = "0.1", features = ["v2"] }
anyhow = "1"
tempfile = "3"
thiserror = "2"
tracing = "0.1"
tracing-subscriber = { version = "0.3", features = ["env-filter"] }
clap = { version = "4", features = ["derive"] }
chrono = { version = "0.4", features = ["serde"] }
sha2 = "0.10"
zip = { version = "7.2", default-features = false, features = ["deflate-flate2-zlib-rs"] }
notify = "7"
portable-pty = "0.8"
alacritty_terminal = "0.26"
pulldown-cmark = "0.12"
ttf-parser = "0.25.1"
reqwest = { version = "0.12", default-features = false, features = ["rustls-tls", "json", "stream", "system-proxy"] }
ignore = "0.4"
# Pinned exactly: crates.io also carries `0.11.1-nightly.*` prereleases.
fff-search = "=0.11.0"

[profile.release]
lto = "thin"
strip = "debuginfo"

[profile.dev]
opt-level = 0
debug = "line-tables-only"

[profile.dev.package."*"]
opt-level = 2
debug = false

[profile.dev-debug]
inherits = "dev"
debug = true

[profile.dev-debug.package."*"]
debug = true

[profile.dev.package.arbor-visual]
opt-level = 3

[profile.dev.package.arbor-visual-gpu]
opt-level = 3
]],
		["README.md"] = [[
<img src="assets/icon.svg" width="64" height="64" alt="Arbor">

# Arbor

**Arbor** is a free, open-source, local-first desktop development environment for orchestrating coding agents — by voice or text.

One permanent orchestrator (**Lead**) runs tasks and agent teams across your own AI coding subscriptions (such as Claude Code and Codex), switches models/providers, creates projects and groups, manages recurring **Bots**, and surfaces diffs, files, previews, and terminals in one desktop workspace. Everything runs locally on your machine with no cloud account required.

## Architecture at a glance

Arbor is split into two cooperating layers:

1. **Background Engine (`apps/arbor` + `crates/*`)** — A Rust workspace that owns sessions, worktrees, agent harnesses, local voice (speech-to-text & text-to-speech), bots/routines, MCP servers, permissions, and the local RPC server.
   - `arbor` — CLI entry point and launcher
   - `arbor-engine` — Background engine daemon (`arbor headless`)
2. **Desktop App (`apps/zgx`)** — A GPU-accelerated native desktop client (`arbor-desktop`) built on [`zgx`](https://github.com/zeronsh/zgx) with Luau UI screens (`apps/zgx/ui/`), built-in themes, and plugins.

See [ARCHITECTURE.md](ARCHITECTURE.md) for the full technical architecture and crate map.

## Repository layout

```text
apps/
  arbor/          CLI (`arbor`) and engine binary (`arbor-engine`)
  zgx/            Native desktop app (`arbor-desktop`) and Luau UI (`ui/`)
crates/           Internal Rust workspace crates (`arbor-*` and `zatex`)
assets/           App icon, UI icons, and notification sounds
dist/             Linux (.desktop), macOS (.plist / .icon), and Windows (Inno Setup) packaging
docs/             ADRs, architecture notes, reference guides, and agent conventions
scripts/          Build, CI, packaging, installer, and verification scripts
```

## Quick start

### Prerequisites

- Rust toolchain pinned in [`rust-toolchain.toml`](rust-toolchain.toml)
- On Linux: system dev libraries installed by [`scripts/ci/apt-install.sh`](scripts/ci/apt-install.sh)
- Optional: [`cargo-nextest`](https://nexte.st/) for fast parallel test execution

### Build

```bash
# Check the Rust workspace (CLI + engine + crates)
cargo check --workspace

# Build the CLI and engine
cargo build -p arbor

# Build the desktop app
cargo build --manifest-path apps/zgx/Cargo.toml --bin arbor-desktop
```

### Run tests

```bash
# Core Rust & end-to-end engine tests (requires cargo-nextest)
scripts/ci/test-core.sh -p arbor --test background_engine --test cli --test e2e --test update_transaction

# Desktop app Rust unit & integration tests
scripts/ci/test-zgx.sh rust
scripts/ci/test-zgx.sh tests

# Luau interface tests (after building the zgx CLI via scripts/ci/build-zgx-cli.sh)
scripts/ci/test-zgx.sh ui ~/zgx-cli/bin/zgx
```

## Data directory & environment variables

By default, Arbor stores its local state in:

- **Linux / macOS**: `~/.arbor` *(automatically falls back to `~/.helm-ade` if `~/.arbor` does not exist yet)*
- **Windows**: `%LOCALAPPDATA%\Arbor` *(automatically falls back to `%LOCALAPPDATA%\Helm` if `Arbor` does not exist yet)*

Override with `ARBOR_DATA_DIR` (legacy `HELM_ADE_DATA_DIR` is also honored as a fallback).

## Documentation

- [Glossary](GLOSSARY.md) & [Theme Context](CONTEXT.md)
- [Architecture](ARCHITECTURE.md)
- [Architecture Decision Records](docs/adr/)
- [Desktop app development](apps/zgx/README.md)
- [Packaging & installers](dist/README.md)
- [CI pipeline](docs/reference/ci.md)
- [Agent & contributor conventions](AGENTS.md)

## Contributing

1. Read [GLOSSARY.md](GLOSSARY.md) and relevant ADRs in [`docs/adr/`](docs/adr/) before starting work.
2. Branch off `main` and open a pull request — keep changes focused and ensure engine, desktop, and UI checks pass.
3. Issues and specs are tracked on GitHub Issues ([`valthvn/arbor`](https://github.com/valthvn/arbor/issues)).

## Attribution & Licence

[MIT](LICENSE).

Arbor originated as a hard fork of [Zeron](https://github.com/zeronsh/zeron) by Wing and its contributors (starting from version `0.3.39`, commit `1b961e6`), and is developed independently. See [ADR 0001](docs/adr/0001-hard-fork-of-zeron.md) and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
]],
		["apps/zgx/Cargo.toml"] = [=[
[workspace]

[package]
name = "arbor-desktop"
version = "0.0.0"
edition = "2024"
license = "MIT"
publish = false

[[bin]]
name = "arbor-desktop"
path = "src/main.rs"

[features]
beta = []
layout_probe = []

[dependencies]
lz4_flex = { version = "0.11", default-features = false, features = ["safe-encode", "safe-decode"] }
zgx = { git = "https://github.com/zeronsh/zgx", rev = "09144063fa556483ee681b65a718fa723e00abaa" }
zgx-desktop = { git = "https://github.com/zeronsh/zgx", rev = "09144063fa556483ee681b65a718fa723e00abaa", features = ["mimalloc", "terminal", "webkitgtk"] }
zgx-script = { git = "https://github.com/zeronsh/zgx", rev = "09144063fa556483ee681b65a718fa723e00abaa", features = ["inspect", "i18n", "scene3d"] }
zgx-gpu = { git = "https://github.com/zeronsh/zgx", rev = "09144063fa556483ee681b65a718fa723e00abaa", default-features = false }
rusqlite = { version = "0.32", features = ["bundled", "limits", "hooks"] }
zgx-run = { git = "https://github.com/zeronsh/zgx", rev = "09144063fa556483ee681b65a718fa723e00abaa", default-features = false, features = ["fetch"] }
image = { version = "0.25.10", default-features = false, features = ["webp", "ico"] }
ureq = { version = "2", features = ["json"] }
png = "0.18"
fontdb = "0.23"
ttf-parser = "0.25"
mermaid-rs-renderer = { version = "=0.3.1", default-features = false }
usvg = { version = "0.46", default-features = false, features = ["text", "system-fonts"] }
resvg = { version = "0.46", default-features = false, features = ["text"] }
serde_json = "1"
rustc-hash = "2"
similar = "2"
sha2 = "0.10"
miniz_oxide = "0.8"
open = "5"
tungstenite = { version = "0.30", default-features = false, features = ["handshake"] }
libc = "0.2"
base64 = "0.22"
zatex = { path = "../../crates/zatex", features = ["bundled"] }
arbor-theme = { path = "../../crates/theme" }
arbor-preview-label = { path = "../../crates/preview-label" }
arbor-voice = { path = "../../crates/voice" }
arbor-cli = { path = "../../crates/cli" }
arbor-launch = { path = "../../crates/launch" }
arbor-notify = { path = "../../crates/notify" }
arbor-proto = { path = "../../crates/proto" }
chrono = "0.4"
serde = "1"
arbor-update = { path = "../../crates/update" }
tokio = { version = "1", features = ["rt-multi-thread", "sync", "time"] }
json5 = "0.4"
arbor-visual = { path = "../../crates/visual" }
arbor-plugin-guard = { path = "../../crates/plugin-guard" }
arbor-visual-gpu = { path = "../../crates/visual-gpu" }
arbor-desktop-pixels = { path = "pixels" }

[target.'cfg(target_os = "macos")'.dependencies]
objc2 = "0.6"
objc2-foundation = { version = "0.3", default-features = false, features = ["std", "NSString"] }
objc2-app-kit = { version = "0.3", default-features = false, features = ["std", "NSHapticFeedback"] }
objc = "0.2"
block = "0.1"
core-foundation = "0.10"
core-graphics = { version = "0.24", features = ["elcapitan", "highsierra", "link"] }
foreign-types = "0.5"
zgx-desktop = { git = "https://github.com/zeronsh/zgx", rev = "09144063fa556483ee681b65a718fa723e00abaa", features = ["ghostty"] }

[target.'cfg(windows)'.dependencies]
windows-sys = { version = "0.61", features = ["Win32_Foundation", "Win32_Graphics_Gdi", "Win32_Media_Audio", "Win32_Storage_FileSystem", "Win32_System_IO", "Win32_System_Console", "Win32_System_Registry", "Win32_System_Threading", "Win32_System_Time", "Win32_UI_WindowsAndMessaging"] }
zgx-desktop = { git = "https://github.com/zeronsh/zgx", rev = "09144063fa556483ee681b65a718fa723e00abaa", features = ["webview2"] }

[target.'cfg(target_os = "linux")'.dependencies]
libdbus-sys = { version = "0.2.7", features = ["vendored"] }

[patch.crates-io]
wgpu-hal = { git = "https://github.com/zeronsh/zgx", rev = "09144063fa556483ee681b65a718fa723e00abaa" }
winit = { git = "https://github.com/zeronsh/zgx", rev = "09144063fa556483ee681b65a718fa723e00abaa" }
accesskit_macos = { git = "https://github.com/zeronsh/zgx", rev = "09144063fa556483ee681b65a718fa723e00abaa" }
accesskit_consumer = { git = "https://github.com/zeronsh/zgx", rev = "09144063fa556483ee681b65a718fa723e00abaa" }
accesskit_atspi_common = { git = "https://github.com/zeronsh/zgx", rev = "09144063fa556483ee681b65a718fa723e00abaa" }
accesskit_unix = { git = "https://github.com/zeronsh/zgx", rev = "09144063fa556483ee681b65a718fa723e00abaa" }
accesskit_windows = { git = "https://github.com/zeronsh/zgx", rev = "09144063fa556483ee681b65a718fa723e00abaa" }
zgx-mlua = { git = "https://github.com/zeronsh/zgx", rev = "09144063fa556483ee681b65a718fa723e00abaa" }
zgx-mlua-sys = { git = "https://github.com/zeronsh/zgx", rev = "09144063fa556483ee681b65a718fa723e00abaa" }

[profile.dev.package."*"]
opt-level = 3
debug = "line-tables-only"

[profile.dev.package.naga]
opt-level = 1

[profile.dev.package.arbor-desktop-pixels]
opt-level = 3

[profile.release]
lto = "thin"
codegen-units = 1

[build-dependencies]
embed-resource = "3.0.11"

[dev-dependencies]
tempfile = "3"

[target.'cfg(windows)'.dev-dependencies]
windows-sys = { version = "0.61", features = ["Win32_UI_Shell"] }
]=],
		["apps/zgx/README.md"] = [[
# Arbor in zgx

Arbor's desktop app, built on [zgx](https://zgx.zeron.sh). The interface is
Luau (`ui/`): it hot-reloads as it is saved, keeping its state, so most work
never rebuilds Rust. The Rust host (`src/main.rs`) makes windows, registers
fonts, answers the scripts' actions, and speaks to an Arbor engine
(`src/engine/`), which owns this machine's agents and plugins.

Subsystem guides: [Composer](docs/composer.md) · [Plugins](docs/plugins.md) ·
[Templates](docs/templates.md) · [Themes](docs/themes.md) · [i18n](docs/i18n.md).

## Running it

Dev builds keep their data in `~/.arbor-staging`, apart from the installed
app's `~/.arbor`. Release packages build with `--features beta`, which uses
`~/.arbor` and port `27754` (see `dist/README.md`). There is no account and
no server: the engine always runs its local profile.

You need Rust 1.85 or newer (edition 2024). The app builds and ships on macOS
(Apple silicon, macOS 13+), Linux (x86_64 and aarch64), and Windows (x86_64).
It lives in `apps/zgx` in `valthvn/arbor`.

On macOS you also need Zig 0.16 (`brew install zig@0.16`): Ghostty draws the
panel's terminals there (`zgx-desktop`'s `ghostty` feature), and zgx builds it
from source. The first build of it takes about six minutes, once; it's then
cached in `~/Library/Caches/zgx-ghostty` for every checkout. Without Zig 0.16
the build stops and says so (`ZIG` points it at another Zig executable).

```sh
cargo build -p zeron --bin arbor-engine   # at the repository root
cd apps/zgx
cargo run --release -- gallery            # the workbench: every component and demo
```

The first build fetches zgx from GitHub (pinned in `Cargo.toml` / `Cargo.lock`)
and takes a few minutes. After that, edits to `ui/` hot-reload in the running
window without rebuilding. Pages worth a look, in the gallery's sidebar:

- **Shell → App shell:** the sidebar (grouped, sorted, your own sections,
  drag and drop, a virtualized list), its rail, the title bar, the composer
  travelling between a new chat and a session, routed with `ui.router`. Its
  "Many" switch gives the sidebar 1,000 sessions.
- **Conversation → Transcript:** a long conversation, virtualized, with replies
  streaming in as incremental markdown.
- **Code → Files, Code editor, Syntax highlighting:** a file tree and viewer,
  an editor on zgx's line-laid-out textarea, and the highlighter behind both.
- **Commands → Command palette, Context menu.**

zgx collects the scripts' garbage itself as the window goes idle
(`zgx::idle`). ⌘[ and ⌘] step back and forward through the pages visited.

All the ways in:

```sh
cargo run --release                 # setup the first time, the main window after
cargo run --release -- onboarding   # setup, in its window
cargo run --release -- main         # the main window: sessions, chats, files
cargo run --release -- gallery      # the design system, dark and light side by side
ARBOR_ZGX_STEP=voice cargo run --release -- onboarding
cargo run --release -- gallery --inspect   # devtools for `zgx inspect` / its MCP
```

Once setup has been finished on this computer, a launch opens the main window;
finishing setup opens it too.

### The engine

Sign-in, Your agents and Connect GitHub are the engine's, over its local
IPC: the engine keeps the session (zgx keeps none of its own), finds the
agents and runs their sign-ins, and runs GitHub's device flow. Dev builds use
the staging engine, port 27971 with its data in `~/.arbor-staging`
(`scripts/staging-app.sh`'s): one already running is used as it is,
otherwise zgx starts `target/debug/arbor-engine` from this checkout's root
(`cargo build -p zeron --bin arbor-engine` there first), detached, against
zgx's edge and sign-in client. Signing in restarts it once, to sync. Dev builds
never touch the production engine unless explicitly requested
(`ARBOR_ZGX_ENGINE_PRODUCTION=1`): ports 27754/27755, `~/.arbor`,
`~/.comet-native`, and `%LOCALAPPDATA%\Arbor` are refused by default.

```sh
ARBOR_ZGX_ENGINE_PORT=27881 ARBOR_ZGX_ENGINE_DATA=/tmp/zgx-engine \
ARBOR_ZGX_ENGINE_HOME=/tmp/zgx-home \
  cargo run --release -- onboarding     # an engine of its own, throwaway
```

`ARBOR_ZGX_ENGINE_HOME` gives the engine zgx starts a home of its own
(`HOME`, `CLAUDE_CONFIG_DIR`, `CODEX_HOME`), so the agents' logins it reads
and writes are that folder's, not this machine's. `ARBOR_ZGX_ENGINE_BIN` picks
another engine; `ARBOR_ZGX_ENGINE_SPAWN=0` only uses one that's running.
`ARBOR_ZGX_NO_BROWSER=1` opens no browser for a sign-in (a path instead
writes the page there, for a test rig). See `src/engine/manager.rs`.
`ARBOR_ZGX_MOCK=1` offers the engine's mock agent in the model picker
(`src/chat.rs`), to run a chat without a paid one; `ARBOR_MOCK_DELAY_MS`
and `ARBOR_MOCK_REPEAT` on the engine it starts pace and lengthen its replies.

This is a Cargo workspace of its own (not a member of the root workspace). zgx
builds against patched crates (`winit`, `wgpu-hal`, `accesskit_*`), and a git
dependency does not carry a patch, so `Cargo.toml` repeats zgx's. Keeping it
separate isolates those patches from the engine and shared crates in the root
workspace. `Cargo.toml` pins a zgx commit; bump the rev and run
`cargo update -p zgx` to move `Cargo.lock`.

## Layout

```
ui/
  .luaurc            strict mode; aliases @ds, @screens
  app.luau           the main window: lint on, ds.setup(), the screen
  gallery.luau       every ds component in both themes: work on it here first
  consent.luau       isolated plugin permission consent window
  template_consent.luau  isolated consent window for keeping/installing templates
  locales/           ICU MessageFormat catalogs (en.json, zh-Hans.json)
  templates/         built-in template overlays (arbor-v2/)
  ds/                the design system: the only place values live
    init.luau        what screens import: Text, Button, Surface, Mark, Steps, setup…
    tokens.luau      app tokens (zeron.*), declared in standard tokens; loads themes
    themes/          arbor-dark.json, arbor-light.json (restyle in place as saved)
    palettes.luau    applies chosen light/dark themes over any active template
    text.luau        type styles × tones (ui.variants)
    button.luau      primary / secondary / ghost / accent × sm / md / lg
    surface.luau     plain / raised / sunken / overlay; interactive; selected
    mark.luau        a harness mark on its tile
    steps.luau       progress dots
    decode.luau      a screen decoding out of characters (layer shader): transitions
    onboarding_frame.luau  setup's window and its steps (ds.Onboarding: Frame,
                     Step and its footer pills, Form)
    card_wall.luau   columns of member cards drifting beside a screen's words
  screens/
    onboarding/      init.luau (the steps in ds.Onboarding.Frame), state.luau,
                     actions.luau, one module per step: signin first
    shell/           the main window: init.luau (the frame), route.luau (where
                     it is: ui.router, the project, session and device open),
                     sidebar.luau (ds.Sidebar on @account/sessions), page.luau
                     (the routed page, cards, split chats), split.luau,
                     title_bar.luau, palette.luau, settings.luau, appearance.luau
    chat/            home.luau (new chat), session.luau, composer.luau, store.luau,
                     lanes.luau, dictation.luau, appshots.luau
    files/           the session page's files (Pane { project, session }):
                     workspace.luau, api.luau (src/files.rs's calls)
    panel/           the companion panel: terminal.luau, browser.luau, previews.luau,
                     home.luau
    plugins/         Settings → Plugins UI (never overridden by templates)
    templates/       Settings → Templates UI (never overridden by templates)
    themes/          Settings → Themes UI
    settings/        Settings' pages (General, Appearance, Notifications, Files,
                     Profile, Providers, Devices, Members, Cloud, Billing, Voice,
                     Appshots, Shortcuts, Archived, About & updates, …)
  assets/            art, icons (paths resolve from ui/)
plugins-builtin/     built-in plugins shipped with the app (git, github, parallax-scenes)
plugins-dev/         example plugins and staging rig
fonts/               Schibsted Grotesk, Martian Mono, Geist, Geist Mono and Instrument Serif
```

## The design system's rules

zgx's design guide has three layers, and this follows them:

1. **Values live in the theme.** Colours, type, radii and spacing are
   tokens: the standard ones (`$text.secondary`, `$space.3`, `$radius.lg`) set
   by `themes/*.json`, and Arbor's own under `zeron.*`, declared in
   `tokens.luau` in terms of standard ones so any theme styles them. To try a
   palette, edit the JSON; every window restyles without reloading scripts.
2. **Components turn tokens into styles** with `ui.variants` (shadcn's
   `cva`): one recipe per component, its axes typed. Axes chosen by a state or
   function (`selected = function() … end`) restyle in Rust without calling
   the script.
3. **Spacing is a scale.** Every padding, margin and gap is a step of
   `space.1`–`space.8` (4, 8, 12, 16, 24, 32, 48, 64), written out in both
   theme files, or one of two half-steps for controls: `arbor.space.hair` (2)
   and `arbor.space.snug` (10). Fixed geometry, like a title bar's height or
   where a control sits beside the traffic lights, is a named constant, not a
   spacing token.
4. **The lint keeps screens honest.** Entries call `ui.theme.strict("warn")`
   first. A hard-coded colour, spacing, radius, type size or shadow in a
   screen warns and names the token to use. `ui.raw(value, "why")` is the
   greppable escape hatch. `ZGX_DESIGN_LINT=error` makes the lint fail.
5. **Corners are concentric. No exceptions.** Anything inside a rounded
   container, its hover wash and selection included, takes the container's
   radius less the inset between them, so the two curves run parallel: a 16
   corner with 4 of inset holds a 12 corner, and a pill's contents are pills.
   Never a fixed radius inside a rounded parent. This holds for what follows
   the container's edge (washes, rows, thumbs, controls in a bar), and there
   an inset at or past the radius means square. A button standing well inside
   a card or dialog keeps its own corner. Work it out from the tokens, so it
   holds when a radius changes, and check every state, not only the one at
   rest. `control.nest` and `control.contain` do this.
6. **A container's inset is even.** A bar, pill, group or card holding
   controls leaves the same room on all four sides of them, measured from the
   controls' boxes, so the top and bottom never read tighter than the sides.
   It's one value, not `px` and `py`. Words inside a button are not this:
   a button's own label keeps its wider side padding.
7. **Data changes in place; never rebuild for it.** The interface is built
   once and follows its states, so new data reaches only what shows it.
   A list is a keyed `ui.each` (`(item, i, row)` when its items change),
   its rows staying their items' as others come and go. A value that
   changes is read through a function or a state bound to the prop that
   shows it. `ui.presence` and `ui.switch` are for real swaps (loading,
   empty, failed, found; one page to another), keyed by which kind shows,
   never by the data: a key built from data (`table.concat` of ids, a
   count, a name) makes the whole part again for every change, losing its
   focus, its scroll and its place in the flow. Where zgx fixes a prop
   when a node is made (a textarea's `highlight`, a popover's `placement`),
   key by that alone and say why. `zgx lint` doesn't catch this; the
   tests in `ui/tests/*_in_place.test.luau` do, by node identity.

Screens import only from `@ds` plus zgx's layout primitives
(`ui.column`, `ui.row`, `ui.presence`…). Anything a second screen would want
moves into `ds/`, and into the gallery, before it is used.

Glass uses one wash for hover, pressed and selected; selection adds only a
ring, never a drop shadow. The dark window is a #080808 scrim at 90% over the
under-window blur.

## Patterns

What every chat's code follows, scripts and host alike (from the Nov 1
audit; each line names the mistake it keeps out):

- **Props take functions.** A ds prop that can change accepts a value, a
  state or a function (`control.Live<T>`) and reads it through
  `control.value(p)` inside the binding that shows it, so it follows. Pages
  pass a function (`disabled = function() return not admin:get() end`),
  never a `:peek()` taken once, and never wrap a component in a
  `presence` just to refresh a prop. A ds prop that only takes a value is a
  bug to fix in ds, not to work around in the page.
- **Lists from Rust change per entry.** The host publishes what changed: one
  entry (`set_key` on its key or index), not the whole list again, and
  builds Luau values only for that. Streaming a reply touches its one part.
  A whole-list republish costs every row's bindings on every change, and a
  long list of large values fragments the heap.
- **No file, network or process work on the UI thread.** Reading or
  hashing files, spawning a process and waiting on it, and HTTP all go on a
  thread. The answer comes back through an async action's future or
  `zgx::task::latest`.
- **No polling.** Wait on the event: `poll()` on a socket and a wake pipe
  (`engine/rpc.rs`), kqueue (`plugins/file_events.rs`), an engine watch,
  `zgx::task::latest`. A timer is for a deadline someone sees (the next
  stale state, a toast), set for that moment, not a loop checking.
- **Timers belong to what makes them.** `ui.after`/`ui.every` made in an
  effect run are cancelled when it runs again (zgx's "What owns what").
  Start them in an effect or a handler, never in a computed, and never rely
  on one surviving a rerun to clear a flag.
- **A reload changes nothing.** Building must not call the engine or start
  motion except behind keyed state (`visits.once`, `ui.state` flags), since
  a hot reload builds everything again (`tests/reload.rs`).

## Experimenting

- **A component:** run the gallery, edit `ds/*.luau` or a theme file, and
  save. Both themes update side by side.
- **A step:** `ARBOR_ZGX_STEP=<step> … onboarding`. The step is kept across
  saves, so edit its module and watch it change in place.
- **A variant of a component:** add an option to its recipe's axis, try it in
  the gallery, then keep it or delete it.
- **Agents:** `--inspect`, then `zgx inspect tree`, `zgx inspect snapshot`,
  `zgx inspect click '"Continue"'`, or `claude mcp add zgx -- zgx inspect mcp`.
  Install the CLI with `cargo install --git https://github.com/zeronsh/zgx
  zgx-script --bin zgx --features inspect`.
- **Checks:** `zgx lint ui` (performance rules) and `zgx check ui` (types, needs
  luau-lsp).

## Plugins and templates

**A plugin is a folder in the engine's data dir:** `<data>/plugins/<id>/`, with its `arbor-plugin.json`, `init.luau` and files. Dropping one in installs it.

**The engine decides what loads** (`crates/engine/src/plugins`):
- It checks each plugin's signature against the account that owns the key. Every device has its own ed25519 key, registered to the account on the edge.
- It keeps what you allowed.
- It copies each plugin it may run into a snapshot that never changes.

**The app loads only those snapshots** (`src/plugins`):
- Each gets the zgx grants its permissions map to (`src/plugins/grants.rs`).
- Plugins place nodes by selector (`#id`, `.class`, a role and name). The elements are mapped in `src/plugins/elements.rs`, which agents read through `describe_elements`.
- What a plugin reads of Arbor comes as ids where it's placed, plus records the app keeps for it alone, holding only what its grants allow (`src/plugins/records.rs`): `sessions.read`, `messages.read`, `profile.read`, `account.email` and `files.read`.
- An edit never runs before the engine has checked it again. Your own plugins are re-signed as they're saved, so they reload at once.
- Allowing happens in a window of its own with no plugins (`ui/consent.luau`).

**Templates are whole interfaces**, like WordPress themes. Each is a folder, `<data>/templates/<id>/`, holding `arbor-template.json` and any part of Arbor's UI (`app.luau`, `screens/`, `ds/`, `assets/`…). A file it leaves out is Arbor's own.
- One template is in use at a time. The default, "Arbor v3" (id `zeron`), is always there. "Arbor v2" (id `arbor-v2`), the single-page layout from before v3, is Arbor's too: its files are `ui/templates/arbor-v2/`, installed into `<data>/templates/arbor-v2/` and kept current with each version, built in and trusted only while exactly as this build wrote it (`src/plugins/official.rs`). A test fails when a default file v2 replaces changes, until v2's copy is brought in step (`arbor_v2_is_in_step_with_the_default`).
- Settings → Templates lists them as Plugins lists plugins: Installed (the default and Arbor v2, built in, first) and Yours, a row each with Use and a ⋯ menu (its folder, Duplicate, Delete), and New template (a copy of Arbor's own).
- One is out of date when it was made for another version of Arbor: its manifest's `arbor_version` against this build's (the root workspace's version, which `build.rs` hands zgx as `ARBOR_VERSION`). A save to Arbor's own while developing never makes one out of date; `template_status` still names the files whose Arbor original changed.
- Agents make and change them through Arbor's MCP server: `list_templates`, `create_template`, `use_template`, `template_status`, `delete_template` and `describe_app`.

**Themes are colours, apart from templates** (`src/themes.rs`, `ui/screens/themes/`, `ui/ds/palettes.luau`).
- Settings → Themes lists Arbor's built-in themes (crates/theme: each family's light and dark together, any other variant alone), each template's own `theme.luau` (read as data), and VS Code themes you import (a `.json` or an extension's folder, by Import theme or dropped on the page; rename and remove). Settings → Appearance has a quick pick for each scheme.
- You choose one theme for light and one for dark, kept in `<data>/theme-choice.json`. `ds/palettes` wears them as the window's two themes (`theme-light`, `theme-dark`) over whichever template runs. A scheme with nothing chosen wears the running template's own theme, else Arbor's.
- A theme is data, so it needs no consent and can't run code.
- The catalogue (what's listed, the library, the choice, palettes and what the window moves to keep them legible) is `zeron_theme::catalog`, shared with the engine. Agents read, make, change, delete and wear themes with Arbor's MCP tools (`list_themes`, `get_theme`, `create_theme`, `update_theme`, `delete_theme`, `use_theme`; guide: `docs/themes.md`). The engine tells the window after each change (`WatchThemes`), and the window reads the files again: a theme changed while it's worn restyles in place.
- Built-in themes were templates once (`theme-<key>`). Each launch moves anyone on one to the default template with that theme chosen, and deletes only the folders shaped exactly as Arbor wrote them (`src/plugins/retired_themes.rs`).

**How the window runs one** (`src/plugins/live.rs`):
- The main window always runs from `<data>/templates/.live/`: Arbor's own (`.arbor/`, copied from `ui/`) with the template in use laid over it.
- Switching, or saving a template's file, rewrites only the files that differ, and the window reloads in place. A module's state is kept wherever both have the file.
- These are never a template's: `screens/plugins/`, `screens/templates/`, `account/`, `.luaurc`, and the consent window, which always runs from `ui/`.
- The main window's errors and devtools sources name `.live/…` files. Other windows, and `zgx test ui`, still run `ui/`.

**When a template fails:**
- A file that fails (at load, at build or later) falls back to Arbor's own for that module alone, with one notice.
- If its `app.luau` fails, the whole window goes back to Arbor's own and the template shows as broken.
- Saving the file again retries it.
- **The way back from any template:** View → **Use Arbor v3** (the host's own menu item, which no template can remove; on Windows and Linux, which have no menu bar, it's "Use Arbor v3" in the command palette, and Revert in a preview's toast), `arbor template use zeron`, or launching with `--arbor-template`.

**Plugins layer on whatever template is in use.** One that aims at an element the template dropped (its id or class) says "Not shown in this template" on the Plugins page. That check is static: only literal selectors are seen. A placed node that needs what its place doesn't give draws nothing, and its row says why.

**When a plugin fails** (at load, at build, or later), Arbor goes on without it, with the window's state kept (`src/plugins/recovery.rs`).

**Examples and how to write one:** `plugins-dev/README.md`.

```sh
arbor plugin new my-plugin          # yours, signed; edit init.luau and it reloads
arbor plugin sign <id-or-path>      # sign one you wrote as yours
arbor plugin verify <path>          # who made it, and whether it changed
ARBOR_ZGX_REVIEW=<id> …  main       # (dev) that plugin's consent window at launch, with devtools
ARBOR_ZGX_PLUGIN_LOG=1 …            # (dev) tool calls and answers
arbor template list|use <id>|create <id> [--from F]|status <id>|delete <id>
```

## Packaging and updates

Release builds compile with `--features beta` (which enables production-only
endpoints, `zeron` app identity, and managed engine lifecycle) and ship `ui/`
and `plugins-builtin/` beside the binary so templates inherit from Arbor's
packaged scripts:

- **macOS:** `scripts/package-zgx-macos.sh` builds `Arbor.app` with
  `Contents/MacOS/arbor`, `Contents/MacOS/Arbor Engine`, and
  `Contents/Resources/{ui,plugins-builtin}` (requires macOS 13+).
- **Linux:** `ZGX_VERSION=… ZGX_ENGINE=… scripts/package-linux.sh` packages
  `arbor`, `arbor-engine`, `ui/`, and `plugins-builtin/`.
- **Windows:** `scripts/package-windows.ps1 -ReleasesUrl … -ZgxVersion … -ZgxEngine …`
  packages `arbor.exe` with `beta/<version>/{ui,plugins-builtin,engine/arbor.exe}`.

Packaged builds manage the installed engine (`src/engine/manager.rs`), handle
`arbor://` links including clicked desktop notification banners
(`src/links.rs`), and self-update across release channels via `crates/update`
(`src/about.rs`). See [`dist/README.md`](../../dist/README.md) for full
packaging commands and release artifacts.
]],
		["apps/zgx/src/files.rs"] = [=[
use std::{
    cell::{Cell, RefCell},
    collections::{HashMap, VecDeque},
    path::{Component, Path, PathBuf},
    rc::Rc,
    time::Duration,
};

use serde_json::{Map, Value as Json, json};
use zgx_desktop::WindowContext;
use zgx_script::{ScriptHost, Shared, Value};

use crate::engine::{self, rpc};

const KEPT: usize = 256;
const MAX_PAGES: usize = 64;
const WATCH_WAIT: Duration = Duration::from_secs(20);

struct Slot {
    target: Value,
    generation: u64,
    watch: Option<rpc::Watch>,
    git_watch: Option<rpc::Watch>,
    release: u64,
    users: u32,
}

impl Slot {
    fn join(&mut self, target: Value) -> bool {
        self.users = if self.release != 0 { 1 } else { self.users + 1 };
        self.release = 0;
        self.target = target;
        self.watch.is_some()
    }

    fn leave(&mut self) -> bool {
        self.users = self.users.saturating_sub(1);
        self.users == 0 && self.release == 0
    }
}

const GRACE: Duration = Duration::from_secs(5);

struct Files {
    events: RefCell<Vec<Shared>>,
    git: RefCell<Vec<Shared>>,
    statuses: RefCell<HashMap<String, Value>>,
    frames: RefCell<HashMap<String, VecDeque<Value>>>,
    next: RefCell<HashMap<String, u64>>,
    watches: RefCell<HashMap<String, Slot>>,
    content_searches: Cell<u64>,
    device: RefCell<Option<String>>,
    started: Cell<bool>,
}

thread_local! {
    static FILES: Rc<Files> = Rc::new(Files::new());
}

pub fn install(cx: &mut WindowContext, host: &ScriptHost) {
    engine::install(cx);
    let files = FILES.with(Rc::clone);
    files.events.borrow_mut().push(host.shared("files.events", files.events_value()));
    files.git.borrow_mut().push(host.shared("files.git", files.git_value()));
    let f = files.clone();
    host.function("files.frames", move |arg| f.frames_since(&arg));
    if !files.started.get() {
        files.started.set(true);
        let f = files.clone();
        engine::get().on_connect(move |_| {
            f.device.borrow_mut().take();
            let keys: Vec<String> = f.watches.borrow().keys().cloned().collect();
            for key in keys {
                f.clone().restart(key, true);
            }
        });
    }

    let f = files.clone();
    host.async_action("files.list", move |arg| {
        let f = f.clone();
        async move { f.list(arg).await }
    });
    let f = files.clone();
    host.async_action("files.read", move |arg| {
        let f = f.clone();
        async move { f.read(arg).await }
    });
    let f = files.clone();
    host.async_action("files.chat_image", move |arg| {
        let f = f.clone();
        async move { f.chat_image(arg).await }
    });
    let f = files.clone();
    host.async_action("files.attachment", move |arg| {
        let f = f.clone();
        async move { f.attachment(arg).await }
    });
    let f = files.clone();
    host.async_action("files.image", move |arg| {
        let f = f.clone();
        async move { f.image(arg).await }
    });
    let f = files.clone();
    host.async_action("files.artwork", move |arg| {
        let f = f.clone();
        async move { f.artwork(arg).await }
    });
    let f = files.clone();
    host.async_action("files.write", move |arg| {
        let f = f.clone();
        { let allowed = crate::plugins::preview::refuse("files.write"); async move { allowed?; f.write(arg).await } }
    });
    let f = files.clone();
    host.async_action("files.move", move |arg| {
        let f = f.clone();
        { let allowed = crate::plugins::preview::refuse("files.move"); async move { allowed?; f.move_entry(arg).await } }
    });
    let f = files.clone();
    host.async_action("files.delete", move |arg| {
        let f = f.clone();
        { let allowed = crate::plugins::preview::refuse("files.delete"); async move { allowed?; f.delete(arg).await } }
    });
    let f = files.clone();
    host.async_action("files.search", move |arg| {
        let f = f.clone();
        async move { f.search(arg).await }
    });
    let f = files.clone();
    host.async_action("files.search_content", move |arg| {
        let f = f.clone();
        async move { f.search_content(arg).await }
    });
    let f = files.clone();
    host.async_action("files.create", move |arg| {
        let f = f.clone();
        { let allowed = crate::plugins::preview::refuse("files.create"); async move { allowed?; f.create(arg).await } }
    });
    let f = files.clone();
    host.async_action("files.reveal", move |arg| {
        let f = f.clone();
        async move { f.show(arg, true).await }
    });
    let f = files.clone();
    host.async_action("files.open_external", move |arg| {
        let f = f.clone();
        { let allowed = crate::plugins::preview::refuse("files.open_external"); async move { allowed?; f.show(arg, false).await } }
    });
    let f = files.clone();
    host.async_action("files.watch", move |arg| {
        let f = f.clone();
        async move {
            let key = text(arg.field("key"));
            let target = arg.field("target").cloned().ok_or("no target")?;
            if key.is_empty() {
                return Err("no key".into());
            }
            {
                let mut watches = f.watches.borrow_mut();
                if let Some(slot) = watches.get_mut(&key) {
                    let kept = slot.join(target);
                    return Ok(Value::record([("kept", Value::Bool(kept))]));
                }
                watches.insert(key.clone(), Slot { target, generation: 0, watch: None, git_watch: None, release: 0, users: 1 });
            }
            f.clone().restart(key, false);
            Ok(Value::record([("kept", Value::Bool(false))]))
        }
    });
    let f = files;
    host.action("files.unwatch", move |key| {
        let key = text(Some(&key));
        let token = {
            let mut watches = f.watches.borrow_mut();
            let Some(slot) = watches.get_mut(&key) else {
                return;
            };
            if !slot.leave() {
                return;
            }
            slot.release = operation_token();
            slot.release
        };
        let f = f.clone();
        engine::get().spawn(async move {
            zgx::timer::sleep(GRACE).await;
            let mut watches = f.watches.borrow_mut();
            if watches.get(&key).is_some_and(|slot| slot.release == token) {
                watches.remove(&key);
                drop(watches);
                f.set_git(&key, None);
                f.frames.borrow_mut().remove(&key);
            }
        });
    });
}

fn operation_token() -> u64 {
    thread_local! {
        static NEXT: Cell<u64> = const { Cell::new(0) };
    }
    NEXT.with(|next| {
        next.set(next.get() + 1);
        next.get()
    })
}

fn text(value: Option<&Value>) -> String {
    match value {
        Some(value) => crate::auth::text(value),
        None => String::new(),
    }
}

fn host_absolute(path: &str) -> bool {
    let bytes = path.as_bytes();
    path.starts_with('/')
        || path.starts_with("\\\\")
        || (bytes.len() >= 3 && bytes[0].is_ascii_alphabetic() && bytes[1] == b':' && matches!(bytes[2], b'\\' | b'/'))
}

fn opt_text(value: Option<&Value>) -> Option<String> {
    let t = text(value);
    (!t.is_empty()).then_some(t)
}

const ARTWORK_PATHS: &[&str] = &[
    "public/apple-touch-icon.png",
    "apple-touch-icon.png",
    "public/favicon.png",
    "public/icon.png",
    "public/logo.png",
    "favicon.png",
    "app/icon.png",
    "src/app/icon.png",
    "src-tauri/icons/icon.png",
    "assets/icon.png",
    "src/assets/icon.png",
];
const ARTWORK_MAX: u64 = 2 * 1024 * 1024;

fn local_artwork(root: &Path) -> Option<PathBuf> {
    let canonical = root.canonicalize().ok()?;
    let top = canonical.ancestors().find(|p| p.join(".git").exists()).unwrap_or(&canonical);
    ARTWORK_PATHS.iter().map(|p| top.join(p)).find(|p| {
        std::fs::metadata(p).is_ok_and(|m| m.is_file() && m.len() > 0 && m.len() <= ARTWORK_MAX)
    })
}

const IMAGE_MAX: usize = 8 * 1024 * 1024;
const IMAGE_CHUNK: usize = 384 * 1024;
const PICTURE_MAX: usize = 24 * 1024 * 1024;

fn image_dir() -> Result<std::path::PathBuf, String> {
    engine::data_dir()
        .map(|d| d.join("picture-cache"))
        .ok_or_else(|| "The image couldn't be kept here.".to_string())
}

#[derive(Default)]
struct PictureRead {
    bytes: Vec<u8>,
    mime: String,
    offset: u64,
}

impl PictureRead {
    fn take(&mut self, chunk: &Json) -> Result<bool, String> {
        use base64::Engine as _;
        let mime = chunk["mimeType"].as_str().unwrap_or("");
        if !matches!(mime, "image/png" | "image/jpeg" | "image/webp" | "image/gif")
            || (!self.mime.is_empty() && self.mime != mime)
        {
            return Err("That isn't a picture this can show.".into());
        }
        mime.clone_into(&mut self.mime);
        let data = base64::engine::general_purpose::STANDARD
            .decode(chunk["data"].as_str().unwrap_or(""))
            .map_err(|_| "The image came back garbled.".to_string())?;
        self.bytes.extend_from_slice(&data);
        if self.bytes.len() > PICTURE_MAX {
            return Err("The image is too large to show.".into());
        }
        if chunk["done"].as_bool().unwrap_or(false) {
            return Ok(true);
        }
        let next = chunk["nextOffset"].as_u64().unwrap_or(0);
        if data.is_empty() || next <= self.offset {
            return Err("The image changed while it was read.".into());
        }
        self.offset = next;
        Ok(false)
    }
}

fn keep_image(hash: &str, mime: &str, bytes: &[u8]) -> Result<std::path::PathBuf, String> {
    thread_local! {
        static PRUNED: Cell<bool> = const { Cell::new(false) };
    }
    let dir = image_dir()?;
    if !PRUNED.with(|p| p.replace(true))
        && let Ok(entries) = std::fs::read_dir(&dir)
    {
        let day = std::time::Duration::from_secs(24 * 60 * 60);
        for entry in entries.flatten() {
            let old = entry.metadata().and_then(|m| m.modified()).ok().and_then(|t| t.elapsed().ok());
            if old.is_some_and(|age| age > day) {
                let _ = std::fs::remove_file(entry.path());
            }
        }
    }
    let name: String = hash.chars().filter(char::is_ascii_alphanumeric).take(64).collect();
    if name.is_empty() {
        return Err("The image came back without its hash.".into());
    }
    let ext = match mime {
        "image/png" => "png",
        "image/jpeg" => "jpg",
        "image/gif" => "gif",
        "image/webp" => "webp",
        "image/svg+xml" => "svg",
        "image/bmp" => "bmp",
        "image/tiff" => "tiff",
        _ => "img",
    };
    let file = dir.join(format!("{name}.{ext}"));
    if std::fs::metadata(&file).is_ok_and(|m| m.len() == bytes.len() as u64) {
        return Ok(file);
    }
    std::fs::create_dir_all(&dir).map_err(|e| format!("The image couldn't be kept: {e}"))?;
    let part = dir.join(format!("{name}.{}.part", std::process::id()));
    std::fs::write(&part, bytes)
        .and_then(|_| std::fs::rename(&part, &file))
        .map_err(|e| format!("The image couldn't be kept: {e}"))?;
    Ok(file)
}

fn content_matches(found: &Json) -> Value {
    let matches = found["matches"]
        .as_array()
        .into_iter()
        .flatten()
        .map(|m| {
            let ranges = m["ranges"]
                .as_array()
                .into_iter()
                .flatten()
                .filter_map(|r| {
                    let (a, b) = (r.get(0)?.as_u64()?, r.get(1)?.as_u64()?);
                    Some(Value::record([("from", Value::Num(a as f64)), ("to", Value::Num(b as f64))]))
                })
                .collect();
            Value::record([
                ("path", json_text(m, "path")),
                ("line", num(m["line"].as_u64())),
                ("column", num(m["column"].as_u64().map(|c| c + 1))),
                ("text", json_text(m, "preview")),
                ("ranges", list(ranges)),
            ])
        })
        .collect();
    Value::record([
        ("matches", list(matches)),
        ("truncated", Value::Bool(found["truncated"].as_bool().unwrap_or(false))),
        ("indexing", Value::Bool(found["indexing"].as_bool().unwrap_or(false))),
    ])
}

fn num(n: Option<u64>) -> Value {
    n.map_or(Value::Nil, |n| Value::Num(n as f64))
}

fn json_text(value: &Json, key: &str) -> Value {
    value[key].as_str().map_or(Value::Nil, Value::from)
}

fn list(items: Vec<Value>) -> Value {
    Value::List(items.into())
}

fn said(error: String) -> String {
    if engine::outcome(&error) == "offline" {
        "offline".into()
    } else if error.to_ascii_lowercase().contains("unknown method") {
        "Update Arbor to use this here.".into()
    } else {
        error
    }
}

impl Files {
    fn new() -> Self {
        Self {
            events: RefCell::default(),
            git: RefCell::default(),
            statuses: RefCell::default(),
            frames: RefCell::default(),
            next: RefCell::default(),
            watches: RefCell::default(),
            content_searches: Cell::new(0),
            device: RefCell::default(),
            started: Cell::new(false),
        }
    }

    fn git_value(&self) -> Value {
        let statuses = self.statuses.borrow();
        Value::record(statuses.iter().map(|(k, v)| (k.as_str(), v.clone())))
    }

    fn set_git(&self, key: &str, files: Option<Value>) {
        {
            let mut statuses = self.statuses.borrow_mut();
            match files {
                Some(files) => {
                    statuses.insert(key.to_owned(), files);
                }
                None => {
                    if statuses.remove(key).is_none() {
                        return;
                    }
                }
            }
        }
        let value = self.git_value();
        for shared in self.git.borrow().iter() {
            shared.set(value.clone());
        }
    }

    fn events_value(&self) -> Value {
        Value::record(self.next.borrow().iter().map(|(key, n)| (key.as_str(), Value::Num(*n as f64))))
    }

    fn frames_since(&self, arg: &Value) -> Value {
        let key = text(arg.field("key"));
        let since = match arg.field("since") {
            Some(Value::Num(n)) => *n,
            _ => 0.,
        };
        let frames = self.frames.borrow();
        let out: Vec<Value> = frames
            .get(&key)
            .into_iter()
            .flatten()
            .filter(|f| matches!(f.field("n"), Some(Value::Num(n)) if *n > since))
            .cloned()
            .collect();
        list(out)
    }

    fn push_frame(&self, key: &str, sequence: Option<u64>, resync: bool, changes: Vec<Value>) {
        let n = {
            let mut next = self.next.borrow_mut();
            let at = next.entry(key.to_string()).or_insert(1);
            let n = *at;
            *at += 1;
            n
        };
        let frame = Value::record([
            ("n", Value::Num(n as f64)),
            ("key", Value::from(key)),
            ("sequence", num(sequence)),
            ("resync", Value::Bool(resync)),
            ("changes", list(changes)),
        ]);
        {
            let mut all = self.frames.borrow_mut();
            let frames = all.entry(key.to_string()).or_default();
            frames.push_back(frame);
            while frames.len() > KEPT {
                frames.pop_front();
            }
        }
        let value = self.events_value();
        for shared in self.events.borrow().iter() {
            shared.set(value.clone());
        }
    }

    async fn local_device(&self) -> Option<String> {
        if let Some(id) = self.device.borrow().clone() {
            return Some(id);
        }
        let info = engine::get().call("EngineInfo", json!({})).await.ok()?;
        let id = info["deviceId"].as_str()?.to_string();
        *self.device.borrow_mut() = Some(id.clone());
        Some(id)
    }

    async fn is_local(&self, target: &Value) -> bool {
        match opt_text(target.field("device")) {
            None => true,
            Some(device) => self.local_device().await.is_some_and(|local| local == device),
        }
    }

    async fn params(&self, target: Option<&Value>) -> Result<Map<String, Json>, String> {
        let target = target.ok_or("no target")?;
        let mut out = Map::new();
        if let Some(chat) = opt_text(target.field("chat")) {
            out.insert("chatId".into(), Json::String(chat));
        } else if let Some(space) = opt_text(target.field("space")) {
            out.insert("spaceId".into(), Json::String(space));
        } else {
            return Err("no session or project".into());
        }
        Ok(out)
    }

    async fn call(&self, method: &str, params: Map<String, Json>) -> Result<Json, String> {
        engine::get().call(method, Json::Object(params)).await.map_err(said)
    }

    async fn list(&self, arg: Value) -> Result<Value, String> {
        let mut params = self.params(arg.field("target")).await?;
        params.insert("directory".into(), Json::String(text(arg.field("dir"))));
        params.insert("includeIgnored".into(), Json::Bool(true));
        let mut entries = Vec::new();
        let mut first: Option<Json> = None;
        let mut truncated = false;
        for page_number in 0.. {
            let page = self.call("ListWorkspaceDirectory", params.clone()).await?;
            for entry in page["entries"].as_array().into_iter().flatten() {
                entries.push(entry_value(entry));
            }
            truncated = page["truncated"].as_bool().unwrap_or(false);
            let cursor = page["nextCursor"].as_str().map(str::to_owned);
            if first.is_none() {
                first = Some(page);
            }
            match cursor {
                Some(cursor) if page_number + 1 < MAX_PAGES => {
                    params.insert("cursor".into(), Json::String(cursor));
                }
                Some(_) => {
                    truncated = true;
                    break;
                }
                None => break,
            }
        }
        let first = first.unwrap_or(Json::Null);
        let caps = &first["mutationCapabilities"];
        let here = match arg.field("target") {
            Some(target) => self.is_local(target).await,
            None => false,
        };
        Ok(Value::record([
            ("here", Value::Bool(here)),
            ("checkout", json_text(&first, "checkoutId")),
            ("can_move", Value::Bool(caps["moveEntry"].as_bool().unwrap_or(false))),
            ("can_delete", Value::Bool(caps["deleteEntry"].as_bool().unwrap_or(false))),
            ("truncated", Value::Bool(truncated)),
            ("entries", list(entries)),
        ]))
    }

    async fn read(&self, arg: Value) -> Result<Value, String> {
        let mut params = self.params(arg.field("target")).await?;
        params.insert("path".into(), Json::String(text(arg.field("path"))));
        let file = self.call("ReadWorkspaceFile", params).await?;
        let here = match arg.field("target") {
            Some(target) => self.is_local(target).await,
            None => false,
        };
        Ok(Value::record([
            ("here", Value::Bool(here)),
            ("checkout", json_text(&file, "checkoutId")),
            ("path", json_text(&file, "path")),
            ("text", json_text(&file, "text")),
            ("hash", json_text(&file, "contentHash")),
            ("size", num(file["size"].as_u64())),
            ("encoding", json_text(&file, "encoding")),
            ("line_ending", json_text(&file, "lineEnding")),
            ("readonly", json_text(&file, "readOnlyReason")),
            ("truncated", Value::Bool(file["truncated"].as_bool().unwrap_or(false))),
        ]))
    }

    async fn image(&self, arg: Value) -> Result<Value, String> {
        use base64::Engine as _;
        let mut params = self.params(arg.field("target")).await?;
        let path = text(arg.field("path"));
        let checkout = text(arg.field("checkout"));
        if checkout.is_empty() && !host_absolute(&path) {
            return Err("The project's checkout isn't known.".into());
        }
        params.insert("path".into(), Json::String(path));
        params.insert("expectedCheckoutId".into(), Json::String(checkout.clone()));
        params.insert("offset".into(), json!(0));
        params.insert("expectedContentHash".into(), Json::Null);
        let mut bytes = Vec::new();
        let (mut mime, mut size, mut hash) = (None::<String>, None::<u64>, None::<String>);
        for _ in 0..=IMAGE_MAX / IMAGE_CHUNK {
            let chunk = self.call("ReadWorkspaceImage", params.clone()).await?;
            let this_hash = chunk["contentHash"].as_str().unwrap_or("").to_owned();
            let this_mime = chunk["mimeType"].as_str().unwrap_or("").to_owned();
            let this_size = chunk["size"].as_u64().unwrap_or(0);
            let data = base64::engine::general_purpose::STANDARD
                .decode(chunk["data"].as_str().unwrap_or(""))
                .map_err(|_| "The image came back garbled.".to_string())?;
            if chunk["checkoutId"].as_str().unwrap_or("") != checkout
                || this_hash.is_empty()
                || this_size > IMAGE_MAX as u64
                || data.len() > IMAGE_CHUNK
                || hash.as_ref().is_some_and(|h| *h != this_hash)
                || mime.as_ref().is_some_and(|m| *m != this_mime)
                || size.is_some_and(|s| s != this_size)
            {
                return Err("The image changed while it was read.".into());
            }
            bytes.extend_from_slice(&data);
            if bytes.len() as u64 > this_size {
                return Err("The image changed while it was read.".into());
            }
            (mime, size, hash) = (Some(this_mime), Some(this_size), Some(this_hash));
            if chunk["done"].as_bool().unwrap_or(false) {
                if bytes.len() as u64 != this_size {
                    return Err("The image changed while it was read.".into());
                }
                let file = keep_image(hash.as_deref().unwrap_or(""), mime.as_deref().unwrap_or(""), &bytes)?;
                return Ok(Value::record([
                    ("src", Value::from(file.to_string_lossy().as_ref())),
                    ("size", num(size)),
                ]));
            }
            params.insert("offset".into(), json!(chunk["nextOffset"].as_u64().unwrap_or(0)));
            params.insert("expectedContentHash".into(), Json::String(hash.clone().unwrap_or_default()));
        }
        Err("The image is too large to show.".into())
    }

    async fn artwork(&self, arg: Value) -> Result<Value, String> {
        let target = arg.field("target").ok_or("no target")?;
        let found = |path: PathBuf| Value::record([("src", Value::from(path.to_string_lossy().as_ref()))]);
        if self.is_local(target).await {
            let root = PathBuf::from(text(target.field("root")));
            if !root.is_absolute() {
                return Ok(Value::Nil);
            }
            return Ok(local_artwork(&root).map_or(Value::Nil, found));
        }
        let params = self.params(Some(target)).await?;
        for path in ARTWORK_PATHS {
            let mut read = params.clone();
            read.insert("path".into(), Json::String((*path).into()));
            let file = match self.call("ReadWorkspaceFile", read).await {
                Ok(file) => file,
                Err(_) => continue,
            };
            if file["size"].as_u64().is_some_and(|n| n > ARTWORK_MAX) {
                continue;
            }
            let checkout = json_text(&file, "checkoutId");
            let arg = Value::record([
                ("target", target.clone()),
                ("path", Value::from(*path)),
                ("checkout", checkout),
            ]);
            if let Ok(image) = self.image(arg).await
                && let Some(src) = image.field("src")
            {
                return Ok(Value::record([("src", src.clone())]));
            }
        }
        Ok(Value::Nil)
    }

    async fn chat_image(&self, arg: Value) -> Result<Value, String> {
        self.picture(arg, "ReadChatImageChunk").await
    }

    async fn attachment(&self, arg: Value) -> Result<Value, String> {
        self.picture(arg, "ReadAttachmentChunk").await
    }

    async fn picture(&self, arg: Value, method: &str) -> Result<Value, String> {
        use std::hash::{Hash, Hasher};
        let mut params = self.params(arg.field("target")).await?;
        if !params.contains_key("chatId") {
            return Err("no chat".into());
        }
        if method == "ReadAttachmentChunk" {
            params.remove("chatId");
        }
        let path = text(arg.field("path"));
        if !host_absolute(&path) {
            return Err("That picture isn't a path on the task's device.".into());
        }
        params.insert("path".into(), Json::String(path));
        let mut read = PictureRead::default();
        loop {
            params.insert("offset".into(), json!(read.offset));
            let chunk = self.call(method, params.clone()).await?;
            if read.take(&chunk)? {
                break;
            }
        }
        let mut hasher = std::collections::hash_map::DefaultHasher::new();
        read.bytes.hash(&mut hasher);
        let hash = format!("r{:016x}{:x}", hasher.finish(), read.bytes.len());
        let file = keep_image(&hash, &read.mime, &read.bytes)?;
        Ok(Value::record([
            ("src", Value::from(file.to_string_lossy().as_ref())),
            ("size", num(Some(read.bytes.len() as u64))),
        ]))
    }

    async fn search_content(&self, arg: Value) -> Result<Value, String> {
        let mine = self.content_searches.get() + 1;
        self.content_searches.set(mine);
        let mut params = self.params(arg.field("target")).await?;
        let cap = |key: &str, fallback: u64, most: u64| {
            arg.field(key).and_then(Value::as_f64).map_or(fallback, |n| (n.max(1.) as u64).min(most))
        };
        params.insert("query".into(), Json::String(text(arg.field("query"))));
        params.insert("limit".into(), json!(cap("limit", 100, 500)));
        params.insert("perFileLimit".into(), json!(cap("per_file", 3, 50)));
        let found = self.call("SearchWorkspaceContent", params).await?;
        if self.content_searches.get() != mine {
            return Err("superseded".into());
        }
        Ok(content_matches(&found))
    }

    async fn search(&self, arg: Value) -> Result<Value, String> {
        let mut params = self.params(arg.field("target")).await?;
        params.insert("query".into(), Json::String(text(arg.field("query"))));
        params.insert("includeIgnored".into(), Json::Bool(false));
        params.insert("limit".into(), json!(200));
        let found = self.call("SearchWorkspaceFiles", params).await?;
        let items = found
            .as_array()
            .into_iter()
            .flatten()
            .map(|m| {
                Value::record([
                    ("path", json_text(m, "path")),
                    ("dir", Value::Bool(m["kind"].as_str() == Some("directory"))),
                ])
            })
            .collect();
        Ok(list(items))
    }

    async fn write(&self, arg: Value) -> Result<Value, String> {
        let mut params = self.params(arg.field("target")).await?;
        let encoding = match text(arg.field("encoding")).as_str() {
            "utf8Bom" => "utf8Bom",
            _ => "utf8",
        };
        let line_ending = match text(arg.field("line_ending")).as_str() {
            "crlf" => "crlf",
            _ => "lf",
        };
        params.insert("path".into(), Json::String(text(arg.field("path"))));
        params.insert("text".into(), Json::String(text(arg.field("text"))));
        params.insert("expectedContentHash".into(), Json::String(text(arg.field("hash"))));
        params.insert("expectedCheckoutId".into(), Json::String(text(arg.field("checkout"))));
        params.insert("encoding".into(), Json::String(encoding.into()));
        params.insert("lineEnding".into(), Json::String(line_ending.into()));
        let outcome = self.call("WriteWorkspaceFile", params).await?;
        Ok(match outcome["status"].as_str() {
            Some("written") => {
                let file = &outcome["file"];
                Value::record([
                    ("status", Value::from("written")),
                    ("hash", json_text(file, "contentHash")),
                    ("size", num(file["size"].as_u64())),
                ])
            }
            _ => Value::record([
                ("status", Value::from("conflict")),
                ("reason", json_text(&outcome, "reason")),
                ("hash", json_text(&outcome, "currentContentHash")),
            ]),
        })
    }

    fn mutation(outcome: &Json) -> Value {
        match outcome["status"].as_str() {
            Some("applied") => Value::record([("status", Value::from("applied"))]),
            _ => Value::record([
                ("status", Value::from("rejected")),
                ("reason", json_text(outcome, "reason")),
                ("message", json_text(outcome, "message")),
            ]),
        }
    }

    async fn move_entry(&self, arg: Value) -> Result<Value, String> {
        let mut params = self.params(arg.field("target")).await?;
        params.insert("operationId".into(), Json::String(operation_id()));
        params.insert("expectedCheckoutId".into(), Json::String(text(arg.field("checkout"))));
        params.insert("sourcePath".into(), Json::String(text(arg.field("from"))));
        params.insert("destinationPath".into(), Json::String(text(arg.field("to"))));
        params.insert("expectedSourceRevision".into(), Json::String(text(arg.field("rev"))));
        params.insert("expectedKind".into(), Json::String(kind(arg.field("kind"))));
        let outcome = self.call("MoveWorkspaceEntry", params).await?;
        Ok(Self::mutation(&outcome))
    }

    async fn delete(&self, arg: Value) -> Result<Value, String> {
        let mut params = self.params(arg.field("target")).await?;
        params.insert("operationId".into(), Json::String(operation_id()));
        params.insert("expectedCheckoutId".into(), Json::String(text(arg.field("checkout"))));
        params.insert("path".into(), Json::String(text(arg.field("path"))));
        params.insert("expectedSourceRevision".into(), Json::String(text(arg.field("rev"))));
        params.insert("expectedKind".into(), Json::String(kind(arg.field("kind"))));
        params.insert(
            "recursive".into(),
            Json::Bool(arg.field("recursive").is_some_and(Value::truthy)),
        );
        let outcome = self.call("DeleteWorkspaceEntry", params).await?;
        Ok(Self::mutation(&outcome))
    }

    async fn create(&self, arg: Value) -> Result<Value, String> {
        let target = arg.field("target").ok_or("no target")?;
        let relative = text(arg.field("path"));
        let dir = arg.field("dir").is_some_and(Value::truthy);
        let mut params = self.params(Some(target)).await?;
        params.insert("operationId".into(), Json::String(operation_id()));
        params.insert("expectedCheckoutId".into(), Json::String(text(arg.field("checkout"))));
        params.insert("path".into(), Json::String(relative.clone()));
        params.insert("kind".into(), Json::String(if dir { "directory" } else { "file" }.into()));
        match engine::get().call("CreateWorkspaceEntry", Json::Object(params)).await {
            Ok(outcome) => Ok(Self::mutation(&outcome)),
            Err(error) if error.to_ascii_lowercase().contains("unknown method") => {
                if !self.is_local(target).await {
                    return Err("That device's Arbor is too old to make files. Update it, then try again.".into());
                }
                let root = opt_text(target.field("root")).ok_or("This task has no folder to make files in")?;
                make(Path::new(&root), &relative, dir)?;
                Ok(Value::record([("status", Value::from("applied"))]))
            }
            Err(error) => Err(said(error)),
        }
    }

    async fn show(&self, arg: Value, reveal: bool) -> Result<Value, String> {
        let target = arg.field("target").ok_or("no target")?;
        if !self.is_local(target).await {
            return Err("That file is on another device".into());
        }
        let root = opt_text(target.field("root")).ok_or("This task's folder isn't known")?;
        let path = inside(Path::new(&root), &text(arg.field("path")))?;
        let opened = if reveal { reveal_in_finder(&path) } else { open::that_detached(&path) };
        opened.map_err(|error| error.to_string())?;
        Ok(Value::Nil)
    }

    fn restart(self: Rc<Self>, key: String, resync: bool) {
        let generation = {
            let mut watches = self.watches.borrow_mut();
            let Some(slot) = watches.get_mut(&key) else {
                return;
            };
            slot.generation += 1;
            slot.watch = None;
            slot.git_watch = None;
            slot.generation
        };
        let me = self.clone();
        engine::get().spawn(async move {
            let current = |me: &Files| {
                me.watches.borrow().get(&key).filter(|s| s.generation == generation).map(|s| s.target.clone())
            };
            let Some(target) = current(&me) else {
                return;
            };
            let Some(rpc) = engine::get().connection(WATCH_WAIT).await else {
                return;
            };
            let params = match me.params(Some(&target)).await {
                Ok(params) => params,
                Err(error) => {
                    eprintln!("arbor-desktop: files: can't follow {key}: {error}");
                    return;
                }
            };
            if current(&me).is_none() {
                return;
            }
            let (told, git_key) = (me.clone(), key.clone());
            let git_watch = rpc.watch("WatchWorkspaceGitStatus", Json::Object(params.clone()), move |item| {
                told.set_git(&git_key, git_files(&item["status"]));
            });
            let (heard, frame_key) = (me.clone(), key.clone());
            let watch = rpc.watch("WatchWorkspaceFiles", Json::Object(params), move |item| {
                let changes = item["changes"]
                    .as_array()
                    .into_iter()
                    .flatten()
                    .map(|change| {
                        Value::record([
                            ("kind", json_text(change, "kind")),
                            ("path", json_text(change, "path")),
                            ("old_path", json_text(change, "oldPath")),
                        ])
                    })
                    .collect();
                heard.push_frame(
                    &frame_key,
                    item["sequence"].as_u64(),
                    item["resyncRequired"].as_bool().unwrap_or(false),
                    changes,
                );
            });
            let mut watches = me.watches.borrow_mut();
            if let Some(slot) = watches.get_mut(&key)
                && slot.generation == generation
            {
                slot.watch = Some(watch);
                slot.git_watch = Some(git_watch);
                drop(watches);
                if resync {
                    me.push_frame(&key, None, true, Vec::new());
                }
            }
        });
    }
}

fn git_kind(index: &str, worktree: &str) -> &'static str {
    let states = [index, worktree];
    let has = |s: &str| states.contains(&s);
    if has("unmerged") || matches!((index, worktree), ("added", "added") | ("deleted", "deleted")) {
        "conflict"
    } else if has("deleted") && has("untracked") {
        "modified"
    } else if has("deleted") {
        "deleted"
    } else if has("renamed") || has("copied") {
        "renamed"
    } else if has("modified") || has("typeChanged") {
        "modified"
    } else if has("untracked") {
        "untracked"
    } else {
        "added"
    }
}

fn git_files(status: &Json) -> Option<Value> {
    if !status.is_object() || !status["complete"].as_bool().unwrap_or(false) {
        return None;
    }
    let fields: Vec<(Rc<str>, Value)> = status["files"]
        .as_array()
        .into_iter()
        .flatten()
        .filter_map(|file| {
            let path = file["path"].as_str().filter(|p| !p.is_empty() && !p.starts_with('/'))?;
            let kind = git_kind(file["index"].as_str().unwrap_or(""), file["worktree"].as_str().unwrap_or(""));
            Some((Rc::from(path), Value::from(kind)))
        })
        .collect();
    Some(Value::record(fields))
}

fn entry_value(entry: &Json) -> Value {
    let kind = entry["kind"].as_str().unwrap_or("file");
    Value::record([
        ("name", json_text(entry, "name")),
        ("path", json_text(entry, "path")),
        ("dir", Value::Bool(kind == "directory")),
        ("kind", Value::from(kind)),
        ("size", num(entry["size"].as_u64())),
        ("ignored", Value::Bool(entry["ignored"].as_bool().unwrap_or(false))),
        ("readonly", Value::Bool(entry["readOnly"].as_bool().unwrap_or(false))),
        ("rev", json_text(entry, "mutationRevision")),
    ])
}

fn operation_id() -> String {
    thread_local! {
        static NEXT: Cell<u64> = const { Cell::new(0) };
    }
    let n = NEXT.with(|next| {
        next.set(next.get() + 1);
        next.get()
    });
    let nanos = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .map_or(0, |d| d.as_nanos());
    format!("zgx-{:x}-{nanos:x}-{n}", std::process::id())
}

fn kind(value: Option<&Value>) -> String {
    match text(value).as_str() {
        "directory" => "directory",
        "symlink" => "symlink",
        _ => "file",
    }
    .into()
}

fn inside(root: &Path, relative: &str) -> Result<PathBuf, String> {
    let rel = Path::new(relative);
    if !rel.components().all(|c| matches!(c, Component::Normal(_) | Component::CurDir)) {
        return Err("That path can't be used".into());
    }
    let root = root.canonicalize().map_err(|_| "This task's folder isn't there".to_string())?;
    let path = root.join(rel).canonicalize().map_err(|_| "That file isn't there any more".to_string())?;
    if !path.starts_with(&root) {
        return Err("That's outside this project".into());
    }
    Ok(path)
}

#[cfg(target_os = "macos")]
fn reveal_in_finder(path: &Path) -> std::io::Result<()> {
    spawn_reaped(std::process::Command::new("/usr/bin/open").arg("-R").arg(path)).map(|_| ())
}

#[cfg(unix)]
#[cfg_attr(not(target_os = "macos"), allow(dead_code))]
pub(crate) fn spawn_reaped(command: &mut std::process::Command) -> std::io::Result<u32> {
    let mut child = command.spawn()?;
    let pid = child.id();
    std::thread::spawn(move || {
        let _ = child.wait();
    });
    Ok(pid)
}

#[cfg(not(target_os = "macos"))]
fn reveal_in_finder(path: &Path) -> std::io::Result<()> {
    open::that_detached(path.parent().unwrap_or(path))
}

fn make(root: &Path, relative: &str, dir: bool) -> Result<(), String> {
    if !root.is_absolute() {
        return Err("This task's folder isn't known".into());
    }
    let rel = Path::new(relative);
    let plain = !relative.is_empty()
        && rel.components().all(|c| matches!(c, Component::Normal(_)))
        && !rel.components().any(|c| c.as_os_str() == ".git");
    if !plain {
        return Err("That name can't be used".into());
    }
    let root = root.canonicalize().map_err(|_| "This task's folder isn't there".to_string())?;
    let target: PathBuf = root.join(rel);
    let parent = target.parent().ok_or("That name can't be used")?;
    let parent = parent.canonicalize().map_err(|_| "Its folder isn't there any more".to_string())?;
    if !parent.starts_with(&root) {
        return Err("That's outside this project".into());
    }
    let name = target.file_name().ok_or("That name can't be used")?;
    let target = parent.join(name);
    let made = if dir {
        std::fs::create_dir(&target)
    } else {
        std::fs::OpenOptions::new().write(true).create_new(true).open(&target).map(|_| ())
    };
    made.map_err(|error| match error.kind() {
        std::io::ErrorKind::AlreadyExists => "Something already has that name".to_string(),
        std::io::ErrorKind::PermissionDenied => "Arbor isn't allowed to write there".to_string(),
        _ => error.to_string(),
    })
}

#[cfg(test)]
mod tests {
    use super::make;

    #[test]
    fn host_absolute_takes_every_devices_whole_paths() {
        use super::host_absolute;
        for path in [
            "/Users/me/uploads/a.png",
            r"C:\Users\HP MEDIA\AppData\Local\Arbor\uploads\a.png",
            "d:/work/a.png",
            r"\\server\share\a.png",
        ] {
            assert!(host_absolute(path), "{path}");
        }
        for path in ["", "a.png", r"uploads\a.png", "C:", "C:a.png", "1:/a.png"] {
            assert!(!host_absolute(path), "{path}");
        }
    }

    fn chunk(mime: &str, data: &[u8], next: u64, done: bool) -> serde_json::Value {
        use base64::Engine as _;
        serde_json::json!({
            "mimeType": mime,
            "data": base64::engine::general_purpose::STANDARD.encode(data),
            "nextOffset": next,
            "done": done,
        })
    }

    fn read_all(size: usize, step: usize) -> Result<super::PictureRead, String> {
        let mut read = super::PictureRead::default();
        let mut at = 0usize;
        loop {
            let end = (at + step).min(size);
            let data = vec![7u8; end - at];
            if read.take(&chunk("image/png", &data, end as u64, end == size))? {
                return Ok(read);
            }
            assert_eq!(read.offset, end as u64);
            at = end;
        }
    }

    #[test]
    fn a_picture_is_read_whole_in_any_chunks_up_to_the_most() {
        let read = read_all(1_700_000, 45_000).unwrap();
        assert_eq!(read.bytes.len(), 1_700_000);
        assert_eq!(read.mime, "image/png");
        assert_eq!(read_all(super::PICTURE_MAX, 1 << 20).unwrap().bytes.len(), super::PICTURE_MAX);
        assert_eq!(
            read_all(super::PICTURE_MAX + 1, 1 << 20).err().as_deref(),
            Some("The image is too large to show.")
        );
    }

    #[test]
    fn a_picture_read_that_stalls_or_changes_is_refused() {
        let mut read = super::PictureRead::default();
        assert!(read.take(&chunk("image/png", &[], 10, false)).is_err());
        let mut read = super::PictureRead::default();
        assert_eq!(read.take(&chunk("image/png", &[1; 10], 10, false)), Ok(false));
        assert!(read.take(&chunk("image/png", &[1; 10], 10, false)).is_err());
        let mut read = super::PictureRead::default();
        assert_eq!(read.take(&chunk("image/png", &[1; 10], 10, false)), Ok(false));
        assert!(read.take(&chunk("image/jpeg", &[1; 10], 20, true)).is_err());
        assert!(super::PictureRead::default().take(&chunk("image/svg+xml", b"<svg/>", 6, true)).is_err());
    }

    #[test]
    fn a_projects_artwork_is_its_repositorys_logo() {
        let dir = std::env::temp_dir().join(format!("zgx-artwork-test-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(dir.join(".git")).unwrap();
        std::fs::create_dir_all(dir.join("app/web")).unwrap();
        assert_eq!(super::local_artwork(&dir.join("app/web")), None, "none yet");
        std::fs::create_dir_all(dir.join("public")).unwrap();
        std::fs::write(dir.join("favicon.png"), b"png").unwrap();
        std::fs::write(dir.join("public/logo.png"), b"png").unwrap();
        let found = super::local_artwork(&dir.join("app/web")).unwrap();
        assert!(found.ends_with("public/logo.png"), "{found:?}");
        std::fs::write(dir.join("public/logo.png"), vec![0u8; (super::ARTWORK_MAX + 1) as usize]).unwrap();
        assert!(super::local_artwork(&dir).unwrap().ends_with("favicon.png"), "a too big one is passed over");
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[cfg(unix)]
    #[test]
    fn a_child_started_for_the_finder_is_waited_on() {
        let pid = super::spawn_reaped(&mut std::process::Command::new("/usr/bin/true")).expect("started");
        let mut gone = false;
        for _ in 0..100 {
            if unsafe { libc::kill(pid as i32, 0) } != 0 {
                gone = true;
                break;
            }
            std::thread::sleep(std::time::Duration::from_millis(20));
        }
        assert!(gone, "pid {pid} stayed behind");
    }

    #[test]
    fn a_folder_watched_twice_is_let_go_only_by_the_last_and_starts_once() {
        use zgx_script::Value;
        let mut slot = super::Slot { target: Value::Nil, generation: 0, watch: None, git_watch: None, release: 0, users: 1 };
        assert!(!slot.join(Value::Nil));
        assert_eq!(slot.users, 2);
        assert!(!slot.leave(), "one of two letting go mustn't end it");
        assert!(slot.leave());
        slot.release = 42;
        slot.join(Value::Nil);
        assert_eq!((slot.users, slot.release), (1, 0));
        assert!(slot.leave());
        slot.release = 7;
        assert!(!slot.leave(), "a second unwatch mustn't start another grace");
    }

    #[test]
    fn content_matches_read_from_one_with_their_ranges() {
        use zgx_script::Value;
        let found = serde_json::json!({
            "matches": [{ "path": "src/a.rs", "line": 12, "column": 4, "preview": "let ack = 1;", "ranges": [[4, 7]] }],
            "truncated": true,
            "indexing": false,
        });
        let out = super::content_matches(&found);
        let Some(Value::List(matches)) = out.field("matches") else { panic!("no matches: {out:?}") };
        let m = &matches[0];
        assert_eq!(crate::auth::text(m.field("path").unwrap()), "src/a.rs");
        assert!(matches!(m.field("line"), Some(Value::Num(n)) if *n == 12.));
        assert!(matches!(m.field("column"), Some(Value::Num(n)) if *n == 5.), "a column from 1");
        let Some(Value::List(ranges)) = m.field("ranges") else { panic!("no ranges") };
        assert!(matches!(ranges[0].field("from"), Some(Value::Num(n)) if *n == 4.));
        assert!(matches!(out.field("truncated"), Some(Value::Bool(true))));
    }

    #[test]
    fn each_folder_reads_only_its_own_frames_numbered_its_own_way() {
        use zgx_script::Value;
        let files = super::Files::new();
        let n_of = |v: &Value| match v.field("n") {
            Some(Value::Num(n)) => *n as u64,
            _ => 0,
        };
        let asked = |key: &str, since: f64| {
            let arg = Value::record([("key", Value::from(key)), ("since", Value::Num(since))]);
            match files.frames_since(&arg) {
                Value::List(items) => items.iter().map(n_of).collect::<Vec<_>>(),
                other => panic!("not a list: {other:?}"),
            }
        };
        files.push_frame("a", Some(1), false, vec![]);
        files.push_frame("b", Some(1), false, vec![]);
        files.push_frame("a", Some(2), false, vec![]);
        assert_eq!(asked("a", 0.), vec![1, 2], "a's frames, numbered from 1");
        assert_eq!(asked("b", 0.), vec![1], "b's alone, numbered on its own");
        assert_eq!(asked("a", 1.), vec![2], "only those past what was read");
        assert_eq!(asked("c", 0.), Vec::<u64>::new(), "a folder not watched has none");
        let told = files.events_value();
        assert!(matches!(told.field("a"), Some(Value::Num(n)) if *n == 3.));
        assert!(matches!(told.field("b"), Some(Value::Num(n)) if *n == 2.));
        for _ in 0..super::KEPT + 5 {
            files.push_frame("b", None, false, vec![]);
        }
        let b = asked("b", 0.);
        assert_eq!(b.len(), super::KEPT);
        assert!(b[0] > 1);
    }

    #[test]
    fn git_states_read_as_the_tree_marks_them() {
        use super::{git_files, git_kind};
        assert_eq!(git_kind("unchanged", "modified"), "modified");
        assert_eq!(git_kind("added", "unchanged"), "added");
        assert_eq!(git_kind("unchanged", "untracked"), "untracked");
        assert_eq!(git_kind("renamed", "unchanged"), "renamed");
        assert_eq!(git_kind("deleted", "unchanged"), "deleted");
        assert_eq!(git_kind("unmerged", "unmerged"), "conflict");
        assert_eq!(git_kind("added", "added"), "conflict");
        assert!(git_files(&serde_json::json!({"complete": false, "files": []})).is_none());
        assert!(git_files(&serde_json::Value::Null).is_none());
        let files = git_files(&serde_json::json!({"complete": true, "files": [
            {"path": "src/a.rs", "index": "unchanged", "worktree": "modified"},
            {"path": "/abs", "index": "added", "worktree": "unchanged"},
        ]}))
        .expect("known");
        assert_eq!(files.field("src/a.rs").map(|v| crate::auth::text(v)).as_deref(), Some("modified"));
        assert!(files.field("/abs").is_none(), "a path outside the folder is left out");
    }

    #[test]
    fn makes_inside_the_root_only() {
        let dir = std::env::temp_dir().join(format!("zgx-files-{}", std::process::id()));
        std::fs::create_dir_all(dir.join("src")).unwrap();
        make(&dir, "src/new.rs", false).unwrap();
        assert!(dir.join("src/new.rs").is_file());
        make(&dir, "docs", true).unwrap();
        assert!(dir.join("docs").is_dir());
        assert!(make(&dir, "src/new.rs", false).is_err(), "never over a file");
        assert!(make(&dir, "../out.rs", false).is_err());
        assert!(make(&dir, "/etc/x", false).is_err());
        assert!(make(&dir, ".git/x", false).is_err());
        assert!(make(&dir, "missing/x.rs", false).is_err());
        std::fs::remove_dir_all(&dir).unwrap();
    }

    #[test]
    fn shows_only_what_is_inside_the_root() {
        use super::inside;
        let dir = std::env::temp_dir().join(format!("zgx-files-show-{}", std::process::id()));
        std::fs::create_dir_all(dir.join("src")).unwrap();
        std::fs::write(dir.join("src/a.rs"), "").unwrap();
        assert!(inside(&dir, "src/a.rs").unwrap().ends_with("src/a.rs"));
        assert!(inside(&dir, "../etc").is_err());
        assert!(inside(&dir, "/etc/hosts").is_err());
        assert!(inside(&dir, "src/missing.rs").is_err());
        #[cfg(unix)]
        {
            std::os::unix::fs::symlink("/etc", dir.join("away")).unwrap();
            assert!(inside(&dir, "away/hosts").is_err(), "a link out of the root is outside it");
        }
        std::fs::remove_dir_all(&dir).unwrap();
    }
}
]=],
		["apps/zgx/src/heavier_text.rs"] = [[
use std::cell::RefCell;
use std::path::Path;

use zgx_desktop::{WindowContext, WindowHandle};
use zgx_gpu::text;
use zgx_script::{ScriptHost, Value};

const KEPT: &str = "screens%2Fsettings%2Fprefs.luau%3A%3Asettings_heavier_text.json";

thread_local! {
    static WINDOWS: RefCell<Vec<WindowHandle>> = const { RefCell::new(Vec::new()) };
}

pub fn start(state: Option<&Path>) {
    apply(state.is_some_and(kept));
}

pub fn install(cx: &mut WindowContext, host: &ScriptHost) {
    WINDOWS.with(|windows| {
        let mut windows = windows.borrow_mut();
        windows.retain(|window| !window.is_closed());
        windows.push(cx.window.clone());
    });
    host.action("appearance.set_heavier_text", |on| {
        if apply(matches!(on, Value::Bool(true))) {
            WINDOWS.with(|windows| {
                windows.borrow_mut().retain(|window| {
                    window.request_redraw();
                    !window.is_closed()
                })
            });
        }
    });
}

fn kept(state: &Path) -> bool {
    std::fs::read(state.join(KEPT))
        .ok()
        .and_then(|bytes| serde_json::from_slice::<serde_json::Value>(&bytes).ok())
        .and_then(|value| value.as_bool())
        .unwrap_or(false)
}

fn smoothing(heavier: bool) -> Option<bool> {
    Some(heavier)
}

fn apply(heavier: bool) -> bool {
    let before = text::font_smoothing_epoch();
    text::set_font_smoothing(smoothing(heavier));
    text::font_smoothing_epoch() != before
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn text_is_thin_unless_heavier_text_was_turned_on() {
        let dir = tempfile::tempdir().unwrap();
        assert!(!kept(dir.path()));
        std::fs::write(dir.path().join(KEPT), "true").unwrap();
        assert!(kept(dir.path()));
        std::fs::write(dir.path().join(KEPT), "false").unwrap();
        assert!(!kept(dir.path()));
        std::fs::write(dir.path().join(KEPT), "{").unwrap();
        assert!(!kept(dir.path()));
        assert_eq!(smoothing(false), Some(false));
        assert_eq!(smoothing(true), Some(true));
    }

    #[test]
    fn the_file_read_is_the_one_settings_keeps() {
        let prefs = Path::new(env!("CARGO_MANIFEST_DIR")).join("ui/screens/settings/prefs.luau");
        let source = std::fs::read_to_string(prefs).unwrap();
        assert!(source.contains(r#"ui.persist("settings_heavier_text", false)"#));
    }
}
]],
		["apps/zgx/src/plugins/templates.rs"] = [[
use std::{collections::BTreeSet, path::Path};

pub fn module_of(rel: &str) -> String {
    let stem = rel.strip_suffix(".luau").unwrap_or(rel);
    let stem = stem.strip_suffix("/init").unwrap_or(stem);
    format!("@app/{stem}")
}

pub fn title(module: &str) -> String {
    let stem = module.strip_prefix("@app/screens/").unwrap_or(module);
    stem.split('/')
        .map(|part| {
            let words = part.replace('_', " ");
            let mut chars = words.chars();
            match chars.next() {
                Some(first) => first.to_uppercase().collect::<String>() + chars.as_str(),
                None => String::new(),
            }
        })
        .collect::<Vec<_>>()
        .join(" › ")
}

pub fn catalog(ui: &Path) -> serde_json::Value {
    let mut screens = Vec::new();
    for (rel, path) in super::live::files(&ui.join("screens"), |rel| rel.ends_with(".luau")) {
        let Ok(source) = std::fs::read_to_string(&path) else { continue };
        let rel = format!("screens/{rel}");
        let module = module_of(&rel);
        if module.starts_with("@app/screens/onboarding") {
            continue;
        }
        screens.push(serde_json::json!({
            "module": module,
            "file": rel,
            "title": title(&module),
            "description": describe(&source),
            "elements": elements(&source),
        }));
    }
    serde_json::json!({ "screens": screens })
}

pub fn elements(source: &str) -> Vec<String> {
    let mut ids = BTreeSet::new();
    let mut classes = BTreeSet::new();
    for line in source.lines() {
        let code = line.split("--").next().unwrap_or("");
        if let Some(at) = prop_at(code, "id") {
            if let Some(first) = strings(&code[at..]).into_iter().next() {
                ids.insert(format!("#{first}"));
            }
        }
        if let Some(at) = prop_at(code, "class") {
            for text in strings(&code[at..]) {
                classes.extend(text.split_whitespace().map(|c| format!(".{c}")));
            }
        }
    }
    ids.into_iter().chain(classes).collect()
}

fn prop_at(code: &str, name: &str) -> Option<usize> {
    let pattern = format!("{name} = ");
    let mut from = 0;
    while let Some(i) = code[from..].find(&pattern) {
        let at = from + i;
        let before = code[..at].chars().next_back();
        let plain = before.is_none_or(|c| !(c.is_alphanumeric() || c == '_' || c == '.'));
        if plain {
            return Some(at + pattern.len());
        }
        from = at + pattern.len();
    }
    None
}

fn strings(code: &str) -> Vec<String> {
    let mut out = Vec::new();
    let mut chars = code.char_indices().peekable();
    while let Some((_, c)) = chars.next() {
        match c {
            '"' | '\'' | '`' => {
                let mut text = String::new();
                let mut depth = 0;
                for (_, ch) in chars.by_ref() {
                    if c == '`' && ch == '{' {
                        depth += 1;
                        if depth == 1 {
                            text.push('*');
                        }
                    } else if c == '`' && ch == '}' && depth > 0 {
                        depth -= 1;
                    } else if depth == 0 && ch == c {
                        break;
                    } else if depth == 0 {
                        text.push(ch);
                    }
                }
                if !text.is_empty() && text.chars().all(|ch| ch.is_alphanumeric() || "-_ *".contains(ch)) {
                    out.push(text);
                }
            }
            ',' | '}' | ')' | ';' => break,
            _ => {}
        }
    }
    out
}

pub fn describe(source: &str) -> String {
    let mut words = String::new();
    for line in source.lines() {
        let Some(text) = line.trim().strip_prefix("--") else { break };
        let text = text.trim();
        if text.is_empty() {
            if words.is_empty() {
                continue;
            }
            break;
        }
        if !words.is_empty() {
            words.push(' ');
        }
        words.push_str(text);
    }
    let end = words.find(". ").map(|i| i + 1).unwrap_or(words.len());
    let first: String = words[..end].chars().take(160).collect();
    first.trim_end_matches(':').to_string()
}

pub fn write_if_changed(path: &Path, value: &serde_json::Value) -> bool {
    let bytes = serde_json::to_vec_pretty(value).unwrap_or_default();
    super::live::put(path, &bytes).unwrap_or(false)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn files_name_the_modules_they_are() {
        assert_eq!(module_of("screens/shell/sidebar.luau"), "@app/screens/shell/sidebar");
        assert_eq!(module_of("screens/chat/init.luau"), "@app/screens/chat");
        assert_eq!(title("@app/screens/shell/title_bar"), "Shell › Title bar");
    }

    #[test]
    fn the_catalog_says_what_each_screen_draws_and_the_elements_it_names() {
        let ui = Path::new(env!("CARGO_MANIFEST_DIR")).join("ui");
        let catalog = catalog(&ui);
        let screens = catalog["screens"].as_array().unwrap();
        let bar = screens.iter().find(|s| s["module"] == "@app/screens/shell/title_bar").unwrap();
        assert_eq!(bar["file"], "screens/shell/title_bar.luau");
        assert!(!bar["description"].as_str().unwrap().is_empty());
        let named = |s: &serde_json::Value| -> Vec<String> {
            s["elements"].as_array().unwrap().iter().map(|e| e.as_str().unwrap().to_string()).collect()
        };
        assert!(named(bar).contains(&"#titlebar".to_string()) && named(bar).contains(&"#titlebar-actions".to_string()));
        assert!(screens.iter().all(|s| s.get("hooks").is_none()));
        assert!(screens.iter().all(|s| !s["module"].as_str().unwrap().starts_with("@app/screens/onboarding")));
        assert_eq!(
            elements(concat!(
                "ui.row { id = \"bar\", class = \"row wide\" }\n",
                "x.id = \"not-a-prop\"\nlocal ids = { \"no\" }\n",
                "-- id = \"commented\"\n",
                "ui.div { class = if on then \"tab file-tab\" else \"tab\", id = `row-{t.id}` }\n",
                "ui.div { class = `plugin-tab plugin-{name}` }\n",
                "{ id = s.id }\n",
            )),
            vec!["#bar", "#row-*", ".file-tab", ".plugin-*", ".plugin-tab", ".row", ".tab", ".wide"]
        );
        assert_eq!(
            describe("-- The main window's sidebar: rows. More words here.\n-- And on.\n\nlocal x = 1"),
            "The main window's sidebar: rows."
        );
    }
}
]],
		["apps/zgx/ui/agent_marks_fixture.luau"] = [[
ui.theme.strict("warn")
local ds = require("@ds")
ds.setup()

type Agent = { name: string, seed: string, mark: string?, src: string?, by: string? }

local BUILT_IN: { Agent } = {
	{ name = "Claude Code", seed = "claude-code", mark = "claude", by = "Anthropic" },
	{ name = "Codex", seed = "codex", mark = "openai", by = "OpenAI" },
	{ name = "Cursor", seed = "cursor", mark = "cursor", by = "Cursor" },
	{ name = "Antigravity", seed = "antigravity", mark = "antigravity", by = "Google" },
}
local function registry(id: string, name: string, by: string): Agent
	return { name = name, seed = id, src = `assets/icons/registry/{id}.svg`, by = by }
end
local REGISTRY: { Agent } = {
	registry("factory-droid", "Factory Droid", "Factory AI"),
	registry("gemini", "Gemini CLI", "Google"),
	registry("kimi", "Kimi CLI", "Moonshot AI"),
	registry("qwen-code", "Qwen Code", "Alibaba Qwen"),
	registry("goose", "goose", "Block"),
	registry("cline", "Cline", "Cline Bot"),
	registry("github-copilot-cli", "Copilot", "GitHub"),
	registry("junie", "Junie", "JetBrains"),
	registry("kilo", "Kilo", "Kilo Code"),
	registry("mistral-vibe", "Mistral Vibe", "Mistral AI"),
	registry("auggie", "Auggie CLI", "Augment Code"),
	registry("deepagents", "DeepAgents", "LangChain"),
	registry("amp-acp", "Amp", "Sourcegraph"),
	{ name = "Corust Agent", seed = "corust-agent", by = "Corust" },
}
local OWN: Agent = { name = "Halcyon agent", seed = "own.halcyon-agent", by = "Yours" }

local function mark(a: Agent, size: number, bare: boolean?): Node
	return ds.AgentMark { label = a.name, seed = a.seed, mark = a.mark, src = a.src, size = size, bare = bare }
end

local function heading(text: string): Node
	return ui.text { text, text_size = "$font.size.xs", weight = "$font.weight.semibold", color = "$text.tertiary" }
end

local function all(): { Agent }
	local out = table.clone(BUILT_IN)
	for _, a in REGISTRY do
		table.insert(out, a)
	end
	table.insert(out, OWN)
	return out
end

local function board(theme: string, title: string): Node
	local cards: { Node } = {}
	for _, a in all() do
		table.insert(cards, ui.row {
			gap = "$space.3",
			items = "center",
			mark(a, 32),
			ui.column {
				gap = "$space.1",
				ui.text { a.name, text_size = "$font.size.md", weight = "$font.weight.medium", color = "$text.primary" },
				ui.text { a.by or "", text_size = "$font.size.xs", color = "$text.tertiary" },
			},
		})
	end
	local tabs: { Node } = {}
	for _, a in all() do
		table.insert(tabs, ui.div { w = 28, h = 28, items = "center", justify = "center", mark(a, 16, true) })
	end
	local rows: { Node } = {}
	for i, a in all() do
		if i % 2 == 1 then
			table.insert(rows, ui.row {
				gap = "$space.2",
				items = "center",
				ui.div { w = 18, h = 18, items = "center", justify = "center", mark(a, 14, true) },
				ui.text { a.name, text_size = "$font.size.sm", color = "$text.primary" },
			})
		end
	end
	local sidebar: { Node } = {}
	for i, a in all() do
		if i % 2 == 0 then
			table.insert(sidebar, ui.row {
				gap = "$space.2",
				items = "center",
				ui.div { opacity = 0.9, mark(a, 14, true) },
				ui.text { `Chat on {a.name}`, text_size = "$font.size.sm", color = "$text.secondary" },
			})
		end
	end
	return ui.column {
		theme = theme,
		w = 560,
		p = "$space.6",
		gap = "$space.5",
		bg = "$arbor.window",
		ui.text { title, text_size = "$font.size.lg", weight = "$font.weight.semibold", color = "$text.primary" },
		heading("PROVIDERS · ADD AN AGENT (32, on the tile)"),
		ui.grid { w_full = true, cols = 2, gap = "$space.3", table.unpack(cards) },
		heading("MODEL PICKER (tabs 16, rows 14, bare)"),
		ui.row { gap = "$space.1", flex_wrap = true, table.unpack(tabs) },
		ui.column { gap = "$space.2", table.unpack(rows) },
		heading("SIDEBAR (14, bare)"),
		ui.column { gap = "$space.2", table.unpack(sidebar) },
	}
end

return ui.row {
	id = "agent-marks",
	w_full = true,
	h_full = true,
	board("arbor-light", "Light"),
	board("arbor-dark", "Dark"),
}
]],
		["apps/zgx/ui/demos/example_plugins.luau"] = [[
local ds = require("@ds")
local kit = require("@demos/example_kit")

local tab = ui.state("ex_pl_tab", "installed")
local query = ui.state("ex_pl_query", "")
local shown = ui.state("ex_pl_state", "ready")
local removing = ui.state("ex_pl_removing", false)
local enabled = {
	linear = ui.state("ex_pl_linear", true),
	sentry = ui.state("ex_pl_sentry", true),
	postgres = ui.state("ex_pl_postgres", false),
	playwright = ui.state("ex_pl_playwright", true),
}

local INSTALLED = {
	{ id = "linear", name = "Linear", by = "Arbor", hue = "indigo", version = "2.4.1", about = "Read issues and move them along from a chat." },
	{ id = "sentry", name = "Sentry", by = "Functional Software", hue = "rose", version = "1.9.0", update = "1.10.0", about = "Pull a stack trace and its release into the conversation." },
	{ id = "postgres", name = "Postgres", by = "Arbor", hue = "sky", version = "0.8.3", about = "Let agents read a schema and run read-only queries." },
	{ id = "playwright", name = "Playwright", by = "Microsoft", hue = "emerald", version = "3.2.0", about = "Drive a browser to check what an agent built." },
}
local CATALOG = {
	{ id = "figma", name = "Figma", by = "Figma, Inc.", hue = "orange", version = "1.2.0", about = "Read frames and variables from a design file." },
	{ id = "slack", name = "Slack", by = "Salesforce", hue = "purple", version = "4.0.2", about = "Hear when an agent needs you, where you already are." },
	{ id = "datadog", name = "Datadog", by = "Datadog, Inc.", hue = "violet", version = "0.5.1", about = "Bring a monitor's graph and its logs into a chat." },
}

local function matches(p: any): boolean
	local q = string.lower(query:get())
	return q == "" or string.find(string.lower(p.name .. " " .. p.about), q, 1, true) ~= nil
end

local found = ui.computed(function(): { any }
	local out = {}
	for _, p in (if tab:get() == "installed" then INSTALLED else CATALOG) do
		if matches(p) then
			table.insert(out, p)
		end
	end
	return out
end)

local function row(p: any, installed: boolean): Node
	local control: Node
	if installed then
		control = ui.row {
			gap = "$space.2",
			items = "center",
			if p.update then ds.Button { "Update", tone = "secondary", size = "sm" } else nil,
			ds.Switch { value = enabled[p.id], label = p.name },
			ds.IconButton { icon = "trash-bin-minimalistic", label = `Remove {p.name}`, size = "sm", tone = "quiet", on_click = function() removing:set(true) end },
		}
	else
		control = ds.Button { "Install", tone = "secondary", size = "sm" }
	end
	return ds.Settings.Row {
		label = p.name,
		description = p.about,
		lead = ds.Tile { label = p.name, hue = p.hue, size = 32 },
		badge = if p.update
			then ds.Badge { `{p.version} → {p.update}`, tone = "accent", tabular = true }
			else ds.Badge { p.version, tabular = true },
		control = control,
	}
end

return {
	id = "ex_plugins",
	title = "Plugins",
	about = "Settings → Plugins: what's installed and what could be, searched; each switched on or off, updated or removed. And what shows while the catalog loads, when it can't be reached, and when nothing matches.",
	demo = function()
		local function list(which: string): Node
			return ds.Settings.Each(found, function(p: any): Node
				return row(p, which == "installed")
			end, {
				key = function(p: any): string
					return p.id
				end,
			})
		end
		local function nothing(): Node
			return ds.EmptyState {
				icon = "search",
				title = function(): string
					return `Nothing matches “{query:get()}”`
				end,
				body = "Try another word, or look in the other tab.",
				size = "sm",
				action = { label = "Clear search", on_click = function() query:set("") end },
			}
		end
		local function body(key: string): Node
			if key == "loading" then
				return ds.Settings.Group {
					ds.SkeletonRow { trail = 40 },
					ds.SkeletonRow { title = 96, line = 280, trail = 40 },
					ds.SkeletonRow { title = 120, line = 200, trail = 40 },
					ds.SkeletonRow { title = 84, line = 260, trail = 40 },
				}
			elseif key == "failed" then
				return ds.Callout {
					tone = "danger",
					title = "Couldn't reach the plugin catalog",
					body = "Your installed plugins still work. Arbor will try again when you're back online.",
					action = { label = "Try again", on_click = function() shown:set("ready") end },
				}
			elseif key == "none" then
				return ds.EmptyState {
					icon = "widget",
					title = "No plugins yet",
					body = "Plugins give your agents tools: issue trackers, databases, browsers.",
					action = { label = "Browse plugins", on_click = function() shown:set("ready"); tab:set("browse") end },
				}
			end
			if string.match(key, ":nothing$") then
				return nothing()
			end
			return list(string.match(key, "^list:(%a+)") or "installed")
		end
		return kit.stage {
			states = {
				{ value = "ready", label = "Ready" },
				{ value = "loading", label = "Loading" },
				{ value = "none", label = "Empty" },
				{ value = "failed", label = "Failed" },
			},
			state = shown,
			w = 900,
			h = 640,
			overlays = {
				ds.Dialog {
					open = removing,
					title = "Remove Sentry?",
					body = "Agents lose its tools in every project. Its settings stay, in case it comes back.",
					tone = "danger",
					confirm = { label = "Remove" },
				},
			},
			kit.settings {
				page = "plugins",
				ds.Settings.Page {
					title = "Plugins",
					description = "Tools your agents can use, in every project in Halcyon Labs.",
					trail = ds.SearchField { value = query, placeholder = "Search plugins", size = "sm", w = 200 },
					ui.column {
						w_full = true,
						gap = "$space.4",
						ds.Tabs {
							value = tab,
							label = "Plugins",
							options = {
								{ value = "installed", label = "Installed", count = #INSTALLED },
								{ value = "browse", label = "Browse", count = #CATALOG },
							},
						},
						ui.presence(function(): string
							local s = shown:get()
							if s ~= "ready" then
								return s
							end
							return if #found:get() > 0 then `list:{tab:get()}` else `list:{tab:get()}:nothing`
						end, body, { w_full = true, enter = { opacity = { 0, 1 }, duration = 120 }, exit = { opacity = 0, duration = 60 }, mode = "wait" }),
					},
				},
			},
		}
	end,
}
]],
		["apps/zgx/ui/demos/files.luau"] = [[
local ds = require("@ds")
local control = require("@ds/control")
local FileTree = require("@ds/file_tree")
local FileViewer = require("@ds/file_viewer")
local FilesPane = require("@ds/files_pane")
local Inline = require("@ds/inline_block")
local snapshot = require("@demos/files_snapshot")

type Doc = FileViewer.Doc
local by_path = snapshot :: any
local IMAGE_SIZES: { [string]: { number } } = by_path.images
local TEXTS: { [string]: string } = by_path.texts

local source = ui.state("files_source", "checkout")
local active = ui.state("files_active", nil :: string?)
local reveal = ui.state("files_reveal", nil :: string?)
local doc = ui.state("files_doc", nil :: Doc?)
local pane = ui.state("files_pane", 0)
local tree_shown = ui.persist("files_tree", true)
local head = ui.state("files_head", "line" :: FileViewer.Head)
local pane_commands: { [string]: () -> () } = {}
local pane_ref = ui.ref()
ui.command {
	id = "files.tree",
	title = "Toggle File Tree",
	menu = "View",
	key = FilesPane.keys,
	run = function()
		local toggle = pane_commands.toggle
		if pane_ref.mounted and toggle then
			toggle()
		end
	end,
}
type Note = { key: string, line: number, kind: string? }
local notes = ui.state("files_notes", {} :: { Note })
local note_draft = ui.state("files_note_draft", "")
local function drop_note(key: string)
	local keep: { Note } = {}
	for _, n in notes:peek() do
		if n.key ~= key then
			table.insert(keep, n)
		end
	end
	notes:set(keep)
end
local offset = ui.state("files_offset", 0)
local picked: { path: string, text: string?, image: string? }? = nil

local IMAGE = { png = true, jpg = true, jpeg = true }
local BINARY = {
	ttf = true, otf = true, woff = true, woff2 = true, ico = true, icns = true, zip = true, gz = true,
	tgz = true, a = true, so = true, dylib = true, wasm = true, bin = true, car = true, mp4 = true,
	mov = true, jar = true, rlib = true, pdf = true, keystore = true, gif = true, webp = true, db = true,
	sqlite = true, xcuserstate = true, otc = true, ttc = true, riv = true,
}
local LIMIT = 8 * 1024 * 1024
local UI_DIR = "apps/zgx/ui/"
local moves: { { from: string, to: string } } = {}
local made: { [string]: boolean } = {}
local function original(path: string): string
	for i = #moves, 1, -1 do
		local mv = moves[i]
		if path == mv.to then
			path = mv.from
		elseif string.sub(path, 1, #mv.to + 1) == mv.to .. "/" then
			path = mv.from .. string.sub(path, #mv.to + 1)
		end
	end
	return path
end

local function ext(path: string): string
	return string.lower(string.match(path, "%.([^%./]+)$") or "")
end

local checkout = FileTree.lines(snapshot.name, snapshot.files, snapshot.root)

local large_model: FileTree.Model? = nil
local function hash(n: number): number
	n = bit32.bxor(n, bit32.rshift(n, 16))
	n = (n * 0x45d9f3b) % 0x100000000
	n = bit32.bxor(n, bit32.rshift(n, 16))
	return n
end
local function status_for(i: number): FileTree.Status?
	local r = hash(i) % 1000
	if r < 30 then
		return "modified"
	elseif r < 40 then
		return "added"
	elseif r < 52 then
		return "untracked"
	elseif r < 55 then
		return "deleted"
	elseif r < 57 then
		return "renamed"
	elseif r < 58 then
		return "conflict"
	end
	return nil
end
local WORDS = { "auth", "billing", "cache", "config", "editor", "events", "files", "graph", "index", "layout", "mesh", "net", "parse", "query", "render", "search", "store", "sync", "theme", "worker" }
local function large(): FileTree.Model
	if large_model then
		return large_model
	end
	local m = FileTree.model("monorepo", nil)
	local add = FileTree.add
	local n = 0
	local pkgs = add(m, 0, "packages", true)
	local gen = add(m, 0, "generated", true)
	local vendor = add(m, 0, "vendor", true, "ignored")
	for p = 1, 80 do
		local pkg = add(m, pkgs, string.format("pkg-%02d-%s", p, WORDS[(p - 1) % #WORDS + 1]), true)
		local src = add(m, pkg, "src", true)
		local tests = add(m, pkg, "tests", true)
		for mod = 1, 20 do
			local dir = add(m, src, string.format("%s-%02d", WORDS[(mod - 1) % #WORDS + 1], mod), true)
			for f = 1, 24 do
				n += 1
				add(m, dir, string.format("%s_%02d.ts", WORDS[(f + mod) % #WORDS + 1], f), false, status_for(n), 800 + hash(n) % 24000)
			end
		end
		for f = 1, 40 do
			n += 1
			add(m, tests, string.format("case_%03d.test.ts", f), false, status_for(n), 400 + hash(n) % 6000)
		end
		n += 1
		add(m, pkg, "package.json", false, status_for(n), 640)
		add(m, pkg, "README.md", false, nil, 1800)
		add(m, pkg, "tsconfig.json", false, nil, 320)
	end
	for f = 1, 5000 do
		n += 1
		add(m, gen, string.format("schema_%04d.json", f), false, if f % 97 == 0 then "modified" else nil, 2000 + hash(n) % 40000)
	end
	for f = 1, 400 do
		add(m, vendor, string.format("dep_%03d.js", f), false, "ignored", 9000)
	end
	add(m, 0, "dump.sql", false, "untracked", 48 * 1024 * 1024)
	add(m, 0, "logo.bin", false, nil, 92 * 1024)
	add(m, 0, "README.md", false, "modified", 2400)
	local built = FileTree.finish(m, true)
	large_model = built
	return built
end

local function model(): FileTree.Model
	return if source:peek() == "large" then large() else checkout
end

local function made_up(path: string, size: number): string
	local lines: { string } = {}
	local seed = #path
	for i = 1, #path do
		seed = (seed * 31 + string.byte(path, i)) % 1000003
	end
	local name = string.match(path, "([^/]+)%.%w+$") or "module"
	if ext(path) == "md" then
		return `# {name}\n\nA package of the monorepo: fifty thousand files, made up to show the tree at size.\n\n- Its modules are under \`src/\`.\n- Its tests under \`tests/\`.\n`
	elseif ext(path) == "json" then
		return `\{\n  "name": "{name}",\n  "version": "1.{seed % 40}.0",\n  "private": true\n}\n`
	end
	table.insert(lines, `import \{ {WORDS[seed % #WORDS + 1]} } from "../{WORDS[(seed + 3) % #WORDS + 1]}";`)
	table.insert(lines, "")
	local count = math.clamp(math.floor(size / 40), 20, 4000)
	local i = 0
	while #lines < count do
		i += 1
		local w = WORDS[(seed + i) % #WORDS + 1]
		table.insert(lines, `// {w}: what it does, in a line.`)
		table.insert(lines, `export function {w}{i}(input: string, depth = {i % 7}): number \{`)
		table.insert(lines, `  const parts = input.split("/").filter(Boolean);`)
		table.insert(lines, `  return parts.length * depth + {(seed * i) % 97};`)
		table.insert(lines, "}")
		table.insert(lines, "")
	end
	return table.concat(lines, "\n")
end

local opening = 0
local function open(path: string?)
	opening += 1
	local mine = opening
	if not path then
		doc:set(nil)
		return
	end
	if picked and picked.path == path then
		local p = picked
		doc:set({ path = path, state = "ready", text = p.text, image = p.image, absolute = path })
		return
	end
	local m = model()
	local id = m.by_path[path]
	local node = if id then m.nodes[id] else nil
	local size = if node then node.size else nil
	local status: any = if node then (if node.ignored then "ignored" else node.status) else nil
	local absolute = if m.root then `{m.root}/{path}` else nil
	doc:set({ path = path, state = "loading", size = size, status = status, absolute = absolute })
	local wait = 60 + math.min(320, (size or 0) / 600)
	ui.after(wait, function()
		if mine ~= opening then
			return
		end
		local e = ext(path)
		local d: Doc = { path = path, state = "ready", size = size, status = status, absolute = absolute }
		if not node then
			d.state = "error"
			d.error = "It isn't in this project any more."
		elseif node.gone then
			d.state = "gone"
		elseif IMAGE[e] and m == checkout then
			local from = original(path)
			if string.sub(from, 1, #UI_DIR) == UI_DIR then
				d.image = string.sub(from, #UI_DIR + 1)
				local dims = IMAGE_SIZES[from]
				if dims then
					d.width, d.height = dims[1], dims[2]
				end
			else
				d.state = "error"
				d.error = "The gallery can show only its own pictures from this checkout. Open this one from disk with Open… to see it."
			end
		elseif IMAGE[e] and m.root then
			d.image = `{m.root}/{original(path)}`
			local dims = IMAGE_SIZES[original(path)]
			if dims then
				d.width, d.height = dims[1], dims[2]
			end
		elseif BINARY[e] then
			d.state = "binary"
		elseif (size or 0) > LIMIT then
			d.state = "large"
		elseif made[path] then
			d.text = ""
		elseif m == checkout then
			local text = TEXTS[original(path)]
			if text then
				d.text = text
			else
				d.state = "error"
				d.error = "This file is not in this demo: the gallery carries the text of only a sample of this checkout. Open it from disk with Open… to see it."
			end
		else
			d.text = made_up(path, size or 2000)
		end
		doc:set(d)
	end)
end
local last_source = source:peek()
ui.effect(function()
	local now = source:get()
	if now ~= last_source then
		last_source = now
		active:set(nil)
		offset:set(0)
	end
end)
local last_active: string? = nil
ui.effect(function()
	local a = active:get()
	if a ~= last_active then
		last_active = a
		open(a)
	end
end)

local function open_from_disk()
	ui.open_files({ title = "Open a File" }):after(function(files)
		local f = files and files[1]
		if not f then
			return
		end
		local e = ext(f.name)
		if IMAGE[e] then
			picked = { path = f.path, image = f.path }
			active:set(f.path)
			return
		end
		ui.read_file(f):after(function(text: string)
			picked = { path = f.path, text = text }
			active:set(f.path)
		end)
	end)
end

local did = ui.state("files_did", "")

return {
	id = "files",
	title = "Files",
	fill = true,
	about = "A project's files beside the one they show, one band across both: the tree hides and shows (its toggle, ⇧⌘E), and in a narrow pane comes over the file. This checkout as git lists it, its status and much of its text; or fifty thousand files, to feel the tree at size.",
	demo = function(): Node
		return ui.column {
			w_full = true,
			h_full = true,
			gap = "$space.3",
			ui.row {
				gap = "$space.3",
				items = "center",
				ds.Segmented {
					value = source,
					label = "Project",
					options = { { value = "checkout", label = "This checkout" }, { value = "large", label = "50,000 files" } },
				},
				ds.Segmented {
					value = pane,
					label = "Pane",
					options = { { value = 0, label = "Full" }, { value = 520, label = "520" }, { value = 360, label = "360" } },
				},
				ds.Segmented {
					value = head,
					label = "Header",
					options = { { value = "line", label = "One line" }, { value = "stack", label = "Two lines" }, { value = "path", label = "Path" } },
				},
				ds.Button {
					"Open…",
					tone = "secondary",
					size = "sm",
					on_click = open_from_disk,
				},
				ui.text {
					function(): string
						return did:get()
					end,
					literal = true,
					text_size = "$font.size.sm",
					color = "$text.tertiary",
				},
			},
			ui.presence(function(): string
				return `{source:get()}|{head:get()}`
			end, function(key: string): Node
				local which = string.match(key, "^[^|]*") or "checkout"
				local m = if which == "large" then large() else checkout
				return FilesPane {
					id = "files-pane",
					ref = pane_ref,
					shown = tree_shown,
					head = head:peek(),
					commands = pane_commands,
					w = function(): Length
						local w = pane:get()
						return if w == 0 then "auto" else w
					end,
					grow = function(): number
						return if pane:get() == 0 then 1 else 0
					end,
					self = "start",
					h_full = true,
					rounded = "$radius.xl",
					theme = { arbor = { icon_button = { radius = control.nest("$radius.xl", 1, 6) } } },
					border = 1,
					border_color = "$border.subtle",
					bg = "$surface.base",
					tree = {
						model = m,
						active = active,
						reveal = reveal,
						offset = offset,
						on_reveal = function(path: string)
							did:set(`Would reveal {path} in Finder`)
						end,
						on_rename = function(from: string, to: string): string?
							table.insert(moves, { from = from, to = to })
							did:set(`Renamed {from} → {to}`)
							return nil
						end,
						on_move = function(paths: { string }, into: string): string?
							for _, p in paths do
								local name = string.match(p, "[^/]+$") or p
								table.insert(moves, { from = p, to = if into == "" then name else `{into}/{name}` })
							end
							did:set(`Moved {#paths} into {if into == "" then m.name else into}`)
							return nil
						end,
						on_create = function(path: string, dir: boolean): string?
							made[path] = true
							did:set(`Made {if dir then "folder" else "file"} {path}`)
							return nil
						end,
						on_delete = function(paths: { string }): string?
							did:set(`Moved {#paths} to the Trash`)
							return nil
						end,
					},
					viewer = {
						id = "file-pane",
						doc = doc,
						root = m.name,
						limit = LIMIT,
						blocks = notes,
						block_view = function(b: any, c: any): Node
							if b.kind == "note" then
								return Inline.Note {
									inset = c.inset,
									joined = c.joined,
									from = "Claude",
									body = "This file has no tests yet. `Badge` is the place to start.",
									actions = {
										{
											label = "Dismiss",
											on_click = function()
												drop_note(b.key)
											end,
										},
									},
								}
							elseif b.kind == "thread" then
								return Inline.Thread {
									inset = c.inset,
									joined = c.joined,
									draft = note_draft,
									me = { id = "mira", name = "Mira" },
									comments = {
										{ author = { id = "ada", name = "Ada" }, at = os.time() - 7200, body = "Is this the wash every badge should use?" },
										{ author = { id = "mira", name = "Mira" }, at = os.time() - 1800, body = "Each theme has its own.", mine = true },
									},
								}
							end
							local d = doc:peek()
							return Inline.Composer {
								inset = c.inset,
								joined = c.joined,
								value = note_draft,
								location = `{if d then d.path else ""}:{b.line}`,
								on_cancel = function()
									drop_note(b.key)
								end,
								on_submit = function()
									drop_note(b.key)
								end,
							}
						end,
						on_add_block = function(line: number)
							notes:set({ { key = `note-{line}`, line = line } })
						end,
						on_save = function(path: string, text: string)
							local d = doc:peek()
							if d and d.path == path then
								local next_doc = table.clone(d)
								next_doc.text = text
								next_doc.size = #text
								doc:set(next_doc)
							end
							did:set(`Saved {path}`)
						end,
						on_crumb = function(folder: string)
							reveal:set(if folder == "" then nil else folder)
						end,
						on_reveal = function(path: string)
							did:set(`Would reveal {path} in Finder`)
						end,
						on_open_editor = function(path: string)
							did:set(`Would open {path} in your editor`)
						end,
						on_open_default = function(path: string)
							did:set(`Would open {path} in its app`)
						end,
						on_retry = function(path: string)
							open(path)
						end,
					},
				}
			end, { w_full = true, grow = 1, min_h = 0, items = "start" }),
		}
	end,
}
]],
		["apps/zgx/ui/demos/toggle_button.luau"] = [[
local ds = require("@ds")

local function block(title: string, ...: Child): Node
	return ui.column { gap = "$space.3", ds.SectionTitle { title }, ... }
end
local function row(...: Child): Node
	return ui.row { gap = "$space.3", items = "center", flex_wrap = true, ... }
end

return {
	id = "toggle-button",
	title = "Toggle button",
	about = "An icon button that stays on: the same square, inks and tooltip, holding a selection's flat wash while on.",
	demo = function(): Node
		local case = ui.state("toggle_case", false)
		local word = ui.state("toggle_word", true)
		local regex = ui.state("toggle_regex", false)
		local wrap = ui.state("toggle_wrap", true)
		local on = ui.state("toggle_on", true)
		local off = ui.state("toggle_off", false)
		return ui.column {
			gap = "$space.6",
			block(
				"OFF AND ON",
				row(
					ds.ToggleButton { on = off, label = "Off", text = "Aa" },
					ds.ToggleButton { on = on, label = "On", text = "Aa" },
					ds.ToggleButton { on = off, label = "Off", icon = "wrap-text" },
					ds.ToggleButton { on = on, label = "On", icon = "wrap-text" },
					ds.ToggleButton { on = off, label = "Disabled", icon = "wrap-text", disabled = true }
				)
			),
			block(
				"SIZES",
				row(
					ds.ToggleButton { on = wrap, label = "Small", icon = "wrap-text", size = "sm" },
					ds.ToggleButton { on = wrap, label = "Medium", icon = "wrap-text", size = "md" },
					ds.ToggleButton { on = wrap, label = "Large", icon = "wrap-text", size = "lg" },
					ds.ToggleButton { on = case, label = "Small", text = "Aa", size = "sm" },
					ds.ToggleButton { on = case, label = "Medium", text = "Aa", size = "md" },
					ds.ToggleButton { on = case, label = "Large", text = "Aa", size = "lg" }
				)
			),
			block(
				"BESIDE ICON BUTTONS",
				ds.Glass {
					kind = "island",
					p = "$space.1",
					w = 300,
					ui.row {
						gap = "$arbor.space.hair",
						items = "center",
						ui.text { "Find", grow = 1, px = "$space.2", text_size = "$font.size.sm", color = "$text.tertiary" },
						ds.ToggleButton { on = case, label = "Match Case", text = "Aa", size = "sm", tooltip_side = "bottom" },
						ds.ToggleButton { on = word, label = "Whole Word", text = "ab", size = "sm", tooltip_side = "bottom" },
						ds.ToggleButton { on = regex, label = "Use Pattern", text = ".*", size = "sm", tooltip_side = "bottom" },
						ds.IconButton { icon = "arrow-up", label = "Previous Match", size = "sm", tooltip_side = "bottom" },
						ds.IconButton { icon = "arrow-down", label = "Next Match", size = "sm", tooltip_side = "bottom" },
						ds.IconButton { icon = "close", label = "Close", size = "sm", tooltip_side = "bottom" },
					},
				}
			),
		}
	end,
}
]],
		["apps/zgx/ui/ds/file_tree.luau"] = [=[
local control = require("@self/control")
local token = require("@self/token")
local motion = require("@self/motion")
local MATCH_WEIGHT: number = (ui.theme.get("font.weight.medium") :: number?) or 500
local Icon = require("@self/icon")
local FileIcon = require("@self/file_icons")
local ContextMenu = require("@self/context_menu")
local Kbd = require("@self/kbd")
local FadeText = require("@self/fade_text")
local glass = require("@self/glass")
local IconButtonModule = require("@self/icon_button")
local IconButton = IconButtonModule.IconButton
local Rail = require("@self/rail")
local locale = require("@self/locale")
local EditorMenu = require("@self/editor_menu")

export type Status = "modified" | "added" | "untracked" | "renamed" | "deleted" | "conflict" | "ignored"

export type Entry = {
	name: string,
	lower: string,
	path: string,
	dir: boolean,
	depth: number,
	parent: number,
	kids: { number }?,
	status: Status?,
	roll: Status?,
	ignored: boolean?,
	size: number?,
	gone: boolean?,
	loaded: boolean?,
}
export type Model = {
	name: string,
	root: string?,
	nodes: { Entry },
	top: { number },
	by_path: { [string]: number },
	files: number,
}

local ROW = 26
local PAD_PANE = 8
local BAND_ROOM_PANE = 6
local FLOAT_CORNER = "$radius.xl"
local HEAD_FADE = 12
local INSET = 4
local INDENT = 14
local CHEV = 16
local ICON = 16
local BEND = 6
local MAX_STICKY = 4
local GO = 70
local CLOSE, CLOSE_AFTER = 180, 40
local OPEN = 200
local COME, COME_AFTER = 140, 70
local TYPEAHEAD = 750
local SCROLL_BAND, SCROLL_MAX = 28, 14

local RANK: { [string]: number } = { untracked = 1, added = 2, modified = 3, renamed = 4, deleted = 5, conflict = 6 }
local BY_RANK: { [number]: Status } = { "untracked", "added", "modified", "renamed", "deleted", "conflict" }
local LETTER: { [string]: string } = { modified = "M", added = "A", untracked = "U", renamed = "R", deleted = "D", conflict = "C" }
local SAID: { [string]: string } = {
	modified = "ds.file_tree.status.modified",
	added = "ds.file_tree.status.added",
	untracked = "ds.file_tree.status.untracked",
	renamed = "ds.file_tree.status.renamed",
	deleted = "ds.file_tree.status.deleted",
	conflict = "ds.file_tree.status.conflict",
}
local HOLDS: { [string]: string } = {
	modified = "ds.file_tree.holds.modified",
	added = "ds.file_tree.holds.added",
	untracked = "ds.file_tree.holds.untracked",
	renamed = "ds.file_tree.holds.renamed",
	deleted = "ds.file_tree.holds.deleted",
	conflict = "ds.file_tree.holds.conflict",
}

local M = {}

function M.model(name: string, root: string?): Model
	return { name = name, root = root, nodes = {}, top = {}, by_path = {}, files = 0 }
end

function M.add(m: Model, parent: number, name: string, dir: boolean, status: Status?, size: number?): number
	local p = if parent > 0 then m.nodes[parent] else nil
	local path = if p then p.path .. "/" .. name else name
	local n: Entry = {
		name = name,
		lower = string.lower(name),
		path = path,
		dir = dir,
		depth = if p then p.depth + 1 else 0,
		parent = parent,
		kids = if dir then {} else nil,
		status = if status == "ignored" then nil else status,
		ignored = status == "ignored" or (p ~= nil and p.ignored) or nil,
		size = size,
		gone = status == "deleted" or nil,
	}
	table.insert(m.nodes, n)
	local id = #m.nodes
	if p then
		table.insert(p.kids :: { number }, id)
	else
		table.insert(m.top, id)
	end
	m.by_path[path] = id
	if not dir then
		m.files += 1
	end
	return id
end

local function before(m: Model): (number, number) -> boolean
	local nodes = m.nodes
	return function(a: number, b: number): boolean
		local x, y = nodes[a], nodes[b]
		if x.dir ~= y.dir then
			return x.dir
		end
		if x.lower ~= y.lower then
			return x.lower < y.lower
		end
		return x.name < y.name
	end
end

local function roll_up(m: Model)
	local nodes = m.nodes
	local rank: { number } = table.create(#nodes, 0)
	for i = #nodes, 1, -1 do
		local n = nodes[i]
		if n.parent >= 0 then
			local own = if n.status then RANK[n.status] or 0 else 0
			local r = math.max(own, rank[i])
			rank[i] = r
			if n.parent > 0 and r > rank[n.parent] then
				rank[n.parent] = r
			end
		end
	end
	for i, n in nodes do
		n.roll = if rank[i] > 0 then BY_RANK[rank[i]] else nil
	end
end

function M.finish(m: Model, sorted: boolean?): Model
	if not sorted then
		local cmp = before(m)
		table.sort(m.top, cmp)
		for _, n in m.nodes do
			if n.kids and #n.kids > 1 then
				table.sort(n.kids, cmp)
			end
		end
	end
	roll_up(m)
	return m
end

function M.lines(name: string, text: string, root: string?): Model
	local m = M.model(name, root)
	local function folder(path: string): number
		if path == "" then
			return 0
		end
		local id = m.by_path[path]
		if id then
			return id
		end
		local cut = string.find(path, "/[^/]*$")
		local parent = if cut then folder(string.sub(path, 1, cut - 1)) else 0
		return M.add(m, parent, if cut then string.sub(path, cut + 1) else path, true)
	end
	for line in string.gmatch(text, "[^\n]+") do
		local path, size, status = string.match(line, "^([^\t]*)\t?([^\t]*)\t?([^\t]*)$")
		if path and path ~= "" then
			local dir = string.sub(path, -1) == "/"
			if dir then
				path = string.sub(path, 1, -2)
			end
			local st: Status? = if status and status ~= "" then status :: Status else nil
			local cut = string.find(path, "/[^/]*$")
			local parent = if cut then folder(string.sub(path, 1, cut - 1)) else 0
			local leaf = if cut then string.sub(path, cut + 1) else path
			if dir then
				local id = folder(path)
				if st == "ignored" then
					m.nodes[id].ignored = true
				end
			elseif not m.by_path[path] then
				M.add(m, parent, leaf, false, st, tonumber(size))
			end
		end
	end
	for _, n in m.nodes do
		if n.parent > 0 and m.nodes[n.parent].ignored then
			n.ignored = true
		end
	end
	for i = #m.nodes, 1, -1 do
		local n = m.nodes[i]
		if n.kids and #n.kids > 0 and not n.ignored then
			local all = true
			for _, k in n.kids do
				if not m.nodes[k].ignored then
					all = false
					break
				end
			end
			if all then
				n.ignored = true
			end
		end
	end
	return M.finish(m)
end

local function repath(m: Model, id: number)
	local n = m.nodes[id]
	local p = if n.parent > 0 then m.nodes[n.parent] else nil
	m.by_path[n.path] = nil
	n.path = if p then p.path .. "/" .. n.name else n.name
	n.depth = if p then p.depth + 1 else 0
	m.by_path[n.path] = id
	if n.kids then
		for _, k in n.kids do
			repath(m, k)
		end
	end
end
local function siblings(m: Model, parent: number): { number }
	if parent > 0 then
		local n = m.nodes[parent]
		return if n and n.kids then n.kids else {}
	end
	return if parent == 0 then m.top else {}
end
local function detach(m: Model, id: number)
	local n = m.nodes[id]
	if not n then
		return
	end
	local list = siblings(m, n.parent)
	local i = table.find(list, id)
	if i then
		table.remove(list, i)
	end
end
local function attach(m: Model, id: number, parent: number)
	local list = siblings(m, parent)
	local cmp = before(m)
	local at = #list + 1
	for i, k in list do
		if cmp(id, k) then
			at = i
			break
		end
	end
	table.insert(list, at, id)
	m.nodes[id].parent = parent
end
local function forget(m: Model, id: number)
	local n = m.nodes[id]
	m.by_path[n.path] = nil
	n.parent = -1
	if not n.dir then
		m.files -= 1
	end
	if n.kids then
		for _, k in n.kids do
			forget(m, k)
		end
	end
end

local function within(m: Model, id: number, under: number): boolean
	local i = id
	while i > 0 do
		if i == under then
			return true
		end
		local n = m.nodes[i]
		if not n then
			return false
		end
		i = n.parent
	end
	return false
end

export type Listed = { name: string, dir: boolean, size: number?, ignored: boolean? }

function M.sync(m: Model, path: string, entries: { Listed }): boolean
	local parent = if path == "" then 0 else m.by_path[path]
	if not parent then
		return false
	end
	local changed = false
	if parent > 0 and m.nodes[parent].loaded == false then
		m.nodes[parent].loaded = true
		changed = true
	end
	local seen: { [string]: boolean } = {}
	local added = false
	local under_ignored = parent > 0 and m.nodes[parent].ignored == true
	for _, e in entries do
		seen[e.name] = true
		local full = if path == "" then e.name else path .. "/" .. e.name
		local id = m.by_path[full]
		if id and m.nodes[id].dir ~= e.dir then
			detach(m, id)
			forget(m, id)
			id = nil
		end
		if id then
			local n = m.nodes[id]
			local ign = (e.ignored or under_ignored) or nil
			if n.size ~= e.size or n.ignored ~= ign then
				n.size = e.size
				n.ignored = ign
				changed = true
			end
		else
			local new = M.add(m, parent, e.name, e.dir, if e.ignored then "ignored" else nil, e.size)
			if e.dir then
				m.nodes[new].loaded = false
			end
			added = true
			changed = true
		end
	end
	local sibs = siblings(m, parent)
	local write = 0
	for i = 1, #sibs do
		local k = sibs[i]
		if seen[m.nodes[k].name] then
			write += 1
			if write ~= i then
				sibs[write] = k
			end
		else
			forget(m, k)
			changed = true
		end
	end
	for i = write + 1, #sibs do
		sibs[i] = nil :: any
	end
	if added then
		table.sort(sibs, before(m))
	end
	return changed
end

function M.statuses(m: Model, map: { [string]: string }): boolean
	local nodes = m.nodes
	local rank: { [number]: number } = {}
	if next(map) ~= nil then
		for path, st in map do
			local r = RANK[st] or 0
			if r > 0 then
				local up: number? = m.by_path[path]
				if up then
					if (rank[up] or 0) < r then
						rank[up] = r
						up = nodes[up].parent
					else
						up = nil
					end
				else
					local dir = path
					while true do
						local cut = string.find(dir, "/[^/]*$")
						if not cut then
							break
						end
						dir = string.sub(dir, 1, cut - 1)
						local found = m.by_path[dir]
						if found then
							up = found
							break
						end
					end
				end
				while up and up > 0 do
					if (rank[up] or 0) >= r then
						break
					end
					rank[up] = r
					up = nodes[up].parent
				end
			end
		end
	end
	local changed = false
	for i, n in nodes do
		if n.parent >= 0 then
			local own: Status? = if n.dir or n.ignored then nil else (map[n.path] :: Status?)
			local roll: Status? = if rank[i] then BY_RANK[rank[i]] else nil
			if n.status ~= own or n.roll ~= roll then
				n.status = own
				n.roll = roll
				changed = true
			end
		end
	end
	return changed
end

function M.place(m: Model, path: string, dir: boolean, size: number?): number
	local id = m.by_path[path]
	if id then
		return id
	end
	local cut = string.find(path, "/[^/]*$")
	local parent = if cut then M.place(m, string.sub(path, 1, cut - 1), true) else 0
	local new = M.add(m, parent, if cut then string.sub(path, cut + 1) else path, dir, nil, size)
	detach(m, new)
	attach(m, new, parent)
	if dir then
		m.nodes[new].loaded = false
	end
	return new
end

function M.drop(m: Model, path: string): boolean
	local id = m.by_path[path]
	if not id then
		return false
	end
	detach(m, id)
	forget(m, id)
	return true
end

local function name_problem(m: Model, parent: number, name: string, self_id: number?): string?
	if name == "" or string.match(name, "^%s*$") then
		return locale.s("ds.file_tree.name_needed")
	elseif string.find(name, "/", 1, true) or string.find(name, "\\", 1, true) then
		return locale.s("ds.file_tree.name_slash")
	elseif name == "." or name == ".." or name == ".git" then
		return locale.s("ds.file_tree.name_reserved", { name = name })
	end
	local lower = string.lower(name)
	for _, k in siblings(m, parent) do
		if k ~= self_id and m.nodes[k].lower == lower then
			return locale.s(
				if m.nodes[k].dir then "ds.file_tree.name_taken_folder" else "ds.file_tree.name_taken_file",
				{ name = m.nodes[k].name }
			)
		end
	end
	return nil
end

local function matched(lower: string, q: string): { number }?
	local s = string.find(lower, q, 1, true)
	if s then
		local out: { number } = table.create(#q, 0)
		for i = 0, #q - 1 do
			out[i + 1] = s + i
		end
		return out
	end
	local out: { number } = {}
	local at = 1
	for i = 1, #q do
		local c = string.sub(q, i, i)
		local f = string.find(lower, c, at, true)
		if not f then
			return nil
		end
		table.insert(out, f)
		at = f + 1
	end
	return out
end

export type Props = {
	model: Model,
	active: State<string?>?,
	filter: State<string>?,
	search: boolean?,
	show_ignored: State<boolean>?,
	reveal: State<string?>?,
	offset: State<number>?,
	on_open: ((path: string) -> ())?,
	on_open_new: ((path: string) -> ())?,
	on_add_to_chat: ((paths: { string }, root: string?) -> ())?,
	on_rename: ((from: string, to: string) -> string?)?,
	on_move: ((paths: { string }, into: string) -> string?)?,
	on_create: ((path: string, dir: boolean) -> string?)?,
	on_delete: ((paths: { string }, confirmed: boolean) -> string?)?,
	trash: boolean?,
	openable: (() -> boolean)?,
	float: boolean?,
	head_cut: (() -> number)?,
	more_menu: ((path: string, kind: "file" | "folder") -> { ContextMenu.Entry })?,
	loading: (() -> boolean)?,
	hooks: { tools: string? }?,
	on_reveal: ((path: string) -> ())?,
	head: number?,
	lead: (number | () -> number)?,
	on_expand: ((path: string) -> ())?,
	revision: State<number>?,
	folds: State<{ string }>?,
	[any]: any,
}

local BOX_KEYS = {
	model = true,
	active = true,
	filter = true,
	search = true,
	show_ignored = true,
	reveal = true,
	offset = true,
	on_open = true,
	on_open_new = true,
	on_add_to_chat = true,
	on_rename = true,
	on_move = true,
	on_create = true,
	on_delete = true,
	on_reveal = true,
	head = true,
	lead = true,
	on_expand = true,
	revision = true,
	trash = true,
	loading = true,
	openable = true,
	head_cut = true,
	float = true,
	more_menu = true,
	folds = true,
	hooks = true,
	children = true,
}

function M.float_inset(): number
	return control.nest(FLOAT_CORNER, 1, "$radius.md")
end
function M.float_head(): number
	return (ui.theme.get("arbor.icon_button.lg") :: number? or 28) + 2 * M.float_inset()
end
M.FLOAT_CORNER = FLOAT_CORNER

local function component(props: Props): Node
	local floating = props.float == true
	local PAD: number = if floating then M.float_inset() else PAD_PANE
	local BAND_ROOM: number = if floating then M.float_inset() else BAND_ROOM_PANE
	local m = props.model
	local nodes = m.nodes
	local active = props.active or ui.use_state(nil :: string?)
	local filter = props.filter or ui.use_state("")
	local show_ignored = props.show_ignored or ui.use_state(true)

	local version = ui.use_state(0)
	local narrow_reset: () -> () = function() end
	local function changed()
		narrow_reset()
		version:set(version:peek() + 1)
	end
	local expanded: { [number]: boolean } = {}
	local closed_in_filter: { [number]: boolean } = {}
	local kept_open = props.folds or ui.use_state({} :: { string })
	local function wants_entries(id: number)
		local n = nodes[id]
		if n and n.dir and n.loaded == false and props.on_expand then
			props.on_expand(n.path)
		end
	end
	local function restore_kept(): boolean
		local any = false
		for _, path in kept_open:peek() do
			local id = m.by_path[path]
			if id and not expanded[id] then
				expanded[id] = true
				any = true
				wants_entries(id)
			end
		end
		return any
	end
	restore_kept()
	local keep_pending = false
	local function keep_folds()
		if keep_pending then
			return
		end
		keep_pending = true
		ui.after(0, function()
			keep_pending = false
			local out: { string } = {}
			for id in expanded do
				if nodes[id] and nodes[id].parent >= 0 then
					table.insert(out, nodes[id].path)
				end
			end
			for _, path in kept_open:peek() do
				if not m.by_path[path] and props.on_expand then
					table.insert(out, path)
				end
			end
			kept_open:set(out)
		end)
	end
	local selected: { [number]: boolean } = {}
	local sel_v = ui.use_state(0)
	local cursor = ui.use_state(0)
	local anchor = 0
	local focused = ui.use_state(false)
	local hover_id = ui.use_state(0)
	local renaming = ui.use_state(0)
	local rename_error = ui.use_state("")
	local creating = 0
	local drop_at = ui.use_state(0)
	local dragging = ui.use_state(false)
	local drag_y: number? = nil
	local note = ui.use_state("")
	local note_v = 0

	local list_offset = props.offset or ui.use_state(0)
	local list_view = ui.ref()
	local root_ref = ui.ref()
	local row_refs: { [number]: any } = {}

	local applied = ui.use_state(filter:peek())
	local BIG = 20000
	local typed_v = 0
	ui.effect(function()
		local q = filter:get()
		if #nodes < BIG or q == "" then
			applied:set(q)
			return
		end
		typed_v += 1
		local v = typed_v
		ui.after(90, function()
			if v == typed_v then
				applied:set(q)
			end
		end)
	end)
	local function filtering(): boolean
		return applied:peek() ~= ""
	end
	local function say(text: string)
		note_v += 1
		local v = note_v
		note:set(text)
		ui.after(1200, function()
			if note_v == v then
				note:set("")
			end
		end)
	end

	local clock = ui.use_state(0)
	type Anim = { from: number, to: number, at: number, dur: number, delay: number }
	local function value(a: Anim, t: number): number
		if a.dur <= 0 then
			return a.to
		end
		local p = math.clamp((t - a.at - a.delay) / a.dur, 0, 1)
		p = 1 - (1 - p) ^ 3
		return a.from + (a.to - a.from) * p
	end
	local function still(v: number): Anim
		return { from = v, to = v, at = 0, dur = 0, delay = 0 }
	end
	type Fold = { id: number, h: Anim, o: Anim, done: number }
	local folds: { [number]: Fold } = {}
	local ticking: any = nil
	local function settle()
		local t = clock:peek()
		local any_left, settled = false, false
		for id, f in folds do
			if t >= f.done then
				folds[id] = nil
				settled = true
			else
				any_left = true
			end
		end
		if settled then
			changed()
		end
		if not any_left and ticking then
			ticking:cancel()
			ticking = nil
		end
	end
	local function anim(a: Anim?, from: number, to: number, dur: number, delay: number?): Anim
		local t = clock:peek()
		return { from = if a then value(a, t) else from, to = to, at = t, dur = dur, delay = delay or 0 }
	end
	local function start_clock()
		if not ticking then
			ticking = anime.animate(clock, {
				value = clock:peek() + 1e7,
				duration = 1e7,
				ease = "linear",
				onUpdate = settle,
			})
		end
	end

	local function is_open(id: number): boolean
		if folds[id] then
			return true
		end
		if filtering() then
			return not closed_in_filter[id]
		end
		return expanded[id] == true
	end
	local function wants_open(id: number): boolean
		if filtering() then
			return not closed_in_filter[id]
		end
		return expanded[id] == true
	end
	local function write_open(id: number, on: boolean)
		if filtering() then
			closed_in_filter[id] = if on then nil else true
		else
			expanded[id] = if on then true else nil
			keep_folds()
		end
		if on then
			wants_entries(id)
		end
	end
	local function set_open(id: number, on: boolean, still_fold: boolean?)
		local n = nodes[id]
		if not n or not n.dir or wants_open(id) == on then
			return
		end
		write_open(id, on)
		if not still_fold then
			local f = folds[id]
			local t = clock:peek()
			if on then
				folds[id] = {
					id = id,
					h = anim(f and f.h, 0, 1, OPEN),
					o = anim(f and f.o, 0, 1, COME, COME_AFTER),
					done = t + math.max(OPEN, COME + COME_AFTER),
				}
			else
				folds[id] = {
					id = id,
					o = anim(f and f.o, 1, 0, GO),
					h = anim(f and f.h, 1, 0, CLOSE, CLOSE_AFTER),
					done = t + CLOSE + CLOSE_AFTER,
				}
			end
			start_clock()
		end
		changed()
	end
	local function set_open_deep(id: number, on: boolean)
		local function walk(i: number)
			local n = nodes[i]
			if n.kids then
				for _, k in n.kids do
					if nodes[k].dir then
						write_open(k, on)
						walk(k)
					end
				end
			end
		end
		walk(id)
		if wants_open(id) == on then
			changed()
		else
			set_open(id, on)
		end
	end
	local function collapse_all()
		for id in expanded do
			expanded[id] = nil
		end
		keep_folds()
		if filtering() then
			for i, n in nodes do
				if n.dir then
					closed_in_filter[i] = true
				end
			end
		end
		changed()
	end

	local keep: { [number]: boolean } = {}
	local hits: { [number]: boolean } = {}
	local match_count = ui.use_state(0)
	type Narrow = { q: string, mode: string, ids: { number } }
	local narrow: Narrow? = nil
	local marking: { q: string, mode: string } = { q = "", mode = "literal" }
	narrow_reset = function()
		narrow = nil
	end
	local function refilter(q: string)
		keep, hits = {}, {}
		local count = 0
		if q == "" then
			narrow = nil
			match_count:set(0)
			return
		end
		local lq = string.lower(q)
		local by_path = string.find(lq, "/", 1, true) ~= nil
		local from: { number }? = nil
		local was = narrow
		if was and string.sub(lq, 1, #was.q) == was.q and (was.mode == "path") == by_path then
			from = was.ids
		end
		local function test(i: number, mode: string): boolean
			local n = nodes[i]
			if n.parent < 0 then
				return false
			end
			if mode == "path" then
				return string.find(string.lower(n.path), lq, 1, true) ~= nil
			elseif mode == "fuzzy" then
				return matched(n.lower, lq) ~= nil
			end
			return string.find(n.lower, lq, 1, true) ~= nil
		end
		local found: { number } = {}
		local function scan(mode: string)
			found = {}
			hits = {}
			if from then
				for _, i in from do
					if test(i, mode) then
						hits[i] = true
						table.insert(found, i)
					end
				end
			else
				for i in nodes do
					if test(i, mode) then
						hits[i] = true
						table.insert(found, i)
					end
				end
			end
		end
		local mode = if by_path then "path" else "literal"
		if was and from and was.mode == "fuzzy" then
			mode = "fuzzy"
		end
		scan(mode)
		if #found == 0 and mode == "literal" then
			mode = "fuzzy"
			from = nil
			scan(mode)
		end
		narrow = { q = lq, mode = mode, ids = found }
		marking = { q = lq, mode = mode }
		for _, i in found do
			if not nodes[i].dir then
				count += 1
			end
			local p = i
			while p > 0 and not keep[p] do
				keep[p] = true
				p = nodes[p].parent
			end
		end
		match_count:set(count)
	end

	type Shape = {
		ids: { number },
		index: { [number]: number },
		ends: { [number]: number },
		rest: { [number]: number },
		chain: { [number]: { Fold } },
		moving: { number },
	}
	local current: Shape = { ids = {}, index = {}, ends = {}, rest = {}, chain = {}, moving = {} }
	local last_query = nil :: string?
	local last_revision = if props.revision then props.revision:peek() else 0
	local function build_shape(): Shape
		local q = applied:get()
		show_ignored:get()
		version:get()
		local rev = if props.revision then props.revision:get() else 0
		if rev ~= last_revision then
			last_revision = rev
			narrow = nil
			if q ~= "" then
				last_query = nil
			end
		end
		if q ~= last_query then
			last_query = q
			refilter(q)
			closed_in_filter = {}
		end
		local f_on = q ~= ""
		local ign = show_ignored:peek()
		local s: Shape = { ids = {}, index = {}, ends = {}, rest = {}, chain = {}, moving = {} }
		local ids, index, ends = s.ids, s.index, s.ends
		local view = math.max(600, (list_view.height or 0)) + 2 * ROW
		local budget_rows = math.ceil(view / ROW) + 2
		local function shows(id: number): boolean
			local n = nodes[id]
			if f_on and not keep[id] then
				return false
			end
			if n.ignored and not ign then
				return false
			end
			return true
		end
		local function count(kids: { number }): number
			local c = 0
			for _, k in kids do
				if shows(k) then
					c += 1
					local n = nodes[k]
					if n.kids and is_open(k) then
						c += count(n.kids)
					end
				end
			end
			return c
		end
		type Budget = { left: number, rest: number }
		local function walk(kids: { number }, chain: { Fold }?, budget: Budget?)
			for _, id in kids do
				if shows(id) then
					local n = nodes[id]
					if budget and budget.left <= 0 then
						budget.rest += 1
						if n.kids and is_open(id) then
							budget.rest += count(n.kids)
						end
					else
						if budget then
							budget.left -= 1
						end
						table.insert(ids, id)
						local row = #ids
						index[id] = row
						if chain then
							s.chain[row] = chain
							table.insert(s.moving, row)
						end
						if n.kids and is_open(id) then
							local f = folds[id]
							if f then
								local inner = table.clone(chain or {})
								table.insert(inner, f)
								local b = { left = budget_rows, rest = 0 }
								walk(n.kids, inner, b)
								if b.rest > 0 then
									table.insert(ids, 0)
									local r = #ids
									s.rest[r] = b.rest
									s.chain[r] = inner
									table.insert(s.moving, r)
								end
							else
								walk(n.kids, chain, budget)
							end
						end
						ends[id] = #ids + 1
					end
				end
			end
		end
		walk(m.top, nil, nil)
		return s
	end
	if props.revision then
		local rev_state = props.revision
		ui.effect(function()
			rev_state:get()
			if restore_kept() then
				changed()
			end
		end)
	end
	local shape_v = 0
	local shaped = ui.computed(function(): number
		current = build_shape()
		shape_v += 1
		return shape_v
	end)
	local function shape(): Shape
		shaped:get()
		return current
	end
	local wanted: number? = if props.offset and list_offset:peek() > 0 then list_offset:peek() else nil
	if wanted then
		ui.after(10000, function()
			wanted = nil
		end)
		ui.effect(function()
			local s = shape()
			local want = wanted
			if not want then
				return
			end
			local most = math.max(0, #s.ids * ROW - (list_view.height or 0))
			local to = math.min(want, most)
			if to >= want - 0.5 then
				wanted = nil
				list_offset:set(want)
			elseif to > list_offset:peek() then
				list_offset:set(to)
			end
		end)
	end
	local function shape_peek(): Shape
		shaped:peek()
		return current
	end
	local heights = ui.computed(function(): { number }
		local s = shape()
		local n = #s.ids
		local hs = table.create(n, ROW)
		if #s.moving > 0 then
			local t = clock:get()
			for _, i in s.moving do
				local h = if s.rest[i] then s.rest[i] * ROW else ROW
				for _, f in s.chain[i] do
					h *= value(f.h, t)
				end
				hs[i] = h
			end
		end
		return hs
	end)
	local function top_of(i: number): number
		local s, hs = shape_peek(), heights:peek()
		local y = (i - 1) * ROW
		for _, j in s.moving do
			if j >= i then
				break
			end
			y += hs[j] - ROW
		end
		return y
	end
	local function row_at(y: number): number
		local s, hs = shape_peek(), heights:peek()
		local adj = 0
		for _, j in s.moving do
			local top = (j - 1) * ROW + adj
			if y < top then
				break
			end
			if y < top + hs[j] then
				return j
			end
			adj += hs[j] - ROW
		end
		return math.clamp(math.floor((y - adj) / ROW) + 1, 1, math.max(1, #s.ids))
	end
	local function total(): number
		local s = shape_peek()
		return top_of(#s.ids + 1)
	end

	local function select_only(id: number)
		selected = if id > 0 then { [id] = true } else {}
		anchor = id
		cursor:set(id)
		sel_v:set(sel_v:peek() + 1)
	end
	local function select_range(to: number)
		local s = shape_peek()
		local a, b = s.index[anchor] or s.index[to], s.index[to]
		if not a or not b then
			return select_only(to)
		end
		selected = {}
		for i = math.min(a, b), math.max(a, b) do
			local id = s.ids[i]
			if id > 0 then
				selected[id] = true
			end
		end
		cursor:set(to)
		sel_v:set(sel_v:peek() + 1)
	end
	local function toggle_selected(id: number)
		selected[id] = if selected[id] then nil else true
		anchor = id
		cursor:set(id)
		sel_v:set(sel_v:peek() + 1)
	end
	local function is_selected(id: number): boolean
		sel_v:get()
		return selected[id] == true
	end
	local function targets(id: number): { number }
		if selected[id] then
			local out: { number } = {}
			for _, i in shape_peek().ids do
				if i > 0 and selected[i] then
					table.insert(out, i)
				end
			end
			return out
		end
		return { id }
	end
	local function paths_of(ids: { number }): { string }
		local out: { string } = {}
		for _, i in ids do
			local n = nodes[i]
			if n and n.parent >= 0 then
				table.insert(out, n.path)
			end
		end
		return out
	end
	local function absolute(path: string): string
		return if m.root then m.root .. "/" .. path else path
	end

	local function stack_over(i: number): number
		local id = shape_peek().ids[i] or 0
		local n = if id > 0 then nodes[id] else nil
		local d = if n then n.depth else 0
		return math.min(d, MAX_STICKY)
	end
	local function scroll_into_view(i: number, center: boolean?)
		local view = list_view.height or 0
		if view <= 0 then
			return
		end
		local top = top_of(i)
		local o = list_offset:peek()
		local cover = stack_over(i) * ROW
		local most = math.max(0, total() - view)
		if center then
			list_offset:set(math.clamp(top - (view - ROW) / 2, 0, most))
		elseif top < o + cover then
			list_offset:set(math.clamp(top - cover, 0, most))
		elseif top + ROW > o + view then
			list_offset:set(math.clamp(top + ROW - view, 0, most))
		end
	end
	local function focus_row(id: number, tries: number?)
		ui.after(0, function()
			local r = row_refs[id]
			local el = if r then r:peek() else nil
			if el then
				el:focus()
			elseif (tries or 0) < 4 then
				focus_row(id, (tries or 0) + 1)
			end
		end)
	end
	local function go_to(id: number, how: ("only" | "extend")?, center: boolean?)
		if id <= 0 then
			return
		end
		if how == "extend" then
			select_range(id)
		else
			select_only(id)
		end
		local i = shape_peek().index[id]
		if i then
			scroll_into_view(i, center)
		end
		focus_row(id)
	end

	local function reveal(path: string)
		local id = m.by_path[path]
		if not id then
			return
		end
		local n = nodes[id]
		if not n then
			return
		end
		local p = n.parent
		while p > 0 do
			if not wants_open(p) then
				write_open(p, true)
			end
			local pn = nodes[p]
			if not pn then
				break
			end
			p = pn.parent
		end
		if n.ignored and not show_ignored:peek() then
			show_ignored:set(true)
		end
		changed()
		select_only(id)
		ui.after(0, function()
			local i = shape_peek().index[id]
			if i then
				local view = list_view.height or 0
				local top = top_of(i)
				local o = list_offset:peek()
				if top < o + stack_over(i) * ROW or top + ROW > o + view then
					scroll_into_view(i, true)
				end
			end
		end)
	end
	local opened_here: string? = if props.folds and props.offset then active:peek() else nil
	ui.effect(function()
		local a = active:get()
		if a and a ~= opened_here then
			reveal(a)
		end
		opened_here = nil
	end)
	if props.reveal then
		local r = props.reveal
		ui.effect(function()
			local p = r:get()
			if p then
				reveal(p)
				ui.after(0, function()
					r:set(nil)
				end)
			end
		end)
	end

	local function open_file(id: number)
		local n = nodes[id]
		if n.dir then
			set_open(id, not wants_open(id))
			return
		end
		opened_here = n.path
		active:set(n.path)
		if props.on_open then
			props.on_open(n.path)
		end
	end

	local function open_new(id: number)
		local n = nodes[id]
		local open = props.on_open_new
		if n.dir or not open then
			return
		end
		open(n.path)
	end

	local function apply_rename(id: number, name: string): string?
		local n = nodes[id]
		local problem = name_problem(m, n.parent, name, id)
		if problem then
			return problem
		end
		if name == n.name then
			return nil
		end
		local parent_path = if n.parent > 0 then nodes[n.parent].path .. "/" else ""
		if props.on_rename then
			local refused = props.on_rename(n.path, parent_path .. name)
			if refused then
				return refused
			end
		end
		local was = n.path
		detach(m, id)
		n.name, n.lower = name, string.lower(name)
		attach(m, id, n.parent)
		repath(m, id)
		local a = active:peek()
		if a and (a == was or string.sub(a, 1, #was + 1) == was .. "/") then
			opened_here = n.path .. string.sub(a, #was + 1)
			active:set(opened_here)
		end
		changed()
		return nil
	end
	local function finish_create(id: number, name: string): string?
		local n = nodes[id]
		local problem = name_problem(m, n.parent, name, id)
		if problem then
			return problem
		end
		local parent_path = if n.parent > 0 then nodes[n.parent].path .. "/" else ""
		if props.on_create then
			local refused = props.on_create(parent_path .. name, n.dir)
			if refused then
				return refused
			end
		end
		detach(m, id)
		n.name, n.lower = name, string.lower(name)
		attach(m, id, n.parent)
		repath(m, id)
		n.status = "untracked"
		roll_up(m)
		creating = 0
		changed()
		if not n.dir then
			open_file(id)
		end
		return nil
	end
	local function drop_created()
		if creating > 0 then
			local id = creating
			creating = 0
			detach(m, id)
			forget(m, id)
			changed()
		end
	end
	local function start_rename(id: number)
		rename_error:set("")
		renaming:set(id)
		select_only(id)
		local i = shape_peek().index[id]
		if i then
			scroll_into_view(i)
		end
	end
	local function end_rename(commit: boolean, text: string?)
		local id = renaming:peek()
		if id == 0 then
			return
		end
		if commit and text then
			local problem = if id == creating then finish_create(id, text) else apply_rename(id, text)
			if problem then
				rename_error:set(problem)
				return
			end
		elseif id == creating then
			drop_created()
		end
		renaming:set(0)
		rename_error:set("")
		focus_row(id)
	end
	local function create(dir: boolean, near: number)
		local parent = 0
		if near > 0 then
			parent = if nodes[near].dir then near else nodes[near].parent
		end
		if parent > 0 then
			set_open(parent, true, true)
		end
		drop_created()
		local id = M.add(m, parent, "", dir)
		detach(m, id)
		local list = siblings(m, parent)
		local at = 1
		if not dir then
			for i, k in list do
				at = i + 1
				if not nodes[k].dir then
					at = i
					break
				end
			end
		end
		table.insert(list, math.min(at, #list + 1), id)
		creating = id
		changed()
		start_rename(id)
	end
	local function move(ids: { number }, into: number): string?
		if into > 0 and not nodes[into] then
			return nil
		end
		for _, id in ids do
			local n = nodes[id]
			if not n or n.parent < 0 then
				continue
			end
			if into > 0 and within(m, into, id) then
				return locale.s("ds.file_tree.into_itself")
			end
			local problem = name_problem(m, into, n.name, id)
			if problem and n.parent ~= into then
				return problem
			end
		end
		local moving: { number } = {}
		for _, id in ids do
			local n = nodes[id]
			if n and n.parent >= 0 and n.parent ~= into then
				table.insert(moving, id)
			end
		end
		if #moving == 0 then
			return nil
		end
		if props.on_move then
			local refused = props.on_move(paths_of(moving), if into > 0 and nodes[into] then nodes[into].path else "")
			if refused then
				return refused
			end
		end
		local a = active:peek()
		for _, id in moving do
			local n = nodes[id]
			if not n or n.parent < 0 then
				continue
			end
			local was = n.path
			detach(m, id)
			attach(m, id, into)
			repath(m, id)
			if a and (a == was or string.sub(a, 1, #was + 1) == was .. "/") then
				opened_here = n.path .. string.sub(a, #was + 1)
				active:set(opened_here)
			end
		end
		if into > 0 then
			set_open(into, true)
		end
		roll_up(m)
		changed()
		selected = {}
		for _, id in moving do
			selected[id] = true
		end
		sel_v:set(sel_v:peek() + 1)
		return nil
	end
	local function delete(ids: { number }, confirmed: boolean?)
		if props.on_delete then
			local refused = props.on_delete(paths_of(ids), confirmed == true)
			if refused then
				if refused ~= "" then
					say(refused)
				end
				return
			end
		end
		local s = shape_peek()
		local last = 0
		for _, id in ids do
			last = math.max(last, s.ends[id] or ((s.index[id] or 0) + 1))
		end
		local next_id = s.ids[last] or 0
		for _, id in ids do
			if nodes[id] and nodes[id].parent >= 0 then
				detach(m, id)
				forget(m, id)
			end
		end
		roll_up(m)
		changed()
		select_only(if next_id > 0 and nodes[next_id] and nodes[next_id].parent >= 0 then next_id else 0)
	end
	local function copy(text: string, what: string)
		ui.clipboard.write(text)
		say(what)
	end

	local function menu_for(id: number): { ContextMenu.Entry }
		if not selected[id] then
			select_only(id)
		end
		local ids = targets(id)
		local n = nodes[id]
		local many = #ids > 1
		local paths = paths_of(ids)
		local abs: { string } = {}
		for _, p in paths do
			table.insert(abs, absolute(p))
		end
		local entries: { ContextMenu.Entry } = {}
		local function add(e: ContextMenu.Entry)
			table.insert(entries, e)
		end
		if not many then
			if n.dir then
				add({
					label = if wants_open(id) then locale.s("common.close") else locale.s("common.open"),
					icon = if wants_open(id) then "alt-arrow-down" else "alt-arrow-right",
					shortcut = "enter",
					on_select = function()
						set_open(id, not wants_open(id))
					end,
				})
			else
				add({ label = locale.s("common.open"), icon = "document", shortcut = "enter", on_select = function()
					open_file(id)
				end })
				if props.on_open_new then
					add({ label = locale.s("ds.file_tree.open_new_tab"), icon = "split-columns", shortcut = "cmd+enter", on_select = function()
						open_new(id)
					end })
				end
			end
			if props.on_reveal and (props.openable == nil or props.openable()) then
				add({ label = locale.s("ds.file_tree.reveal", { platform = locale.platform() }), icon = "folder", shortcut = "alt+cmd+r", on_select = function()
					(props.on_reveal :: (string) -> ())(abs[1])
				end })
			end
			add({ separator = true })
			add({ label = locale.s("ds.file_tree.new_file"), icon = "document-add", on_select = function()
				create(false, id)
			end })
			add({ label = locale.s("ds.file_tree.new_folder"), icon = "folder", on_select = function()
				create(true, id)
			end })
			add({ separator = true })
		end
		if props.on_add_to_chat then
			add({ label = locale.s("ds.file_tree.add_to_chat"), icon = "chat-round-line", on_select = function()
				(props.on_add_to_chat :: (paths: { string }, root: string?) -> ())(paths, m.root)
			end })
		end
		add({
			label = if many then locale.s("ds.file_tree.copy_paths") else locale.s("ds.file_tree.copy_path"),
			icon = "copy",
			shortcut = "alt+cmd+c",
			on_select = function()
				copy(table.concat(abs, "\n"), locale.s("ds.file_tree.copied", { n = #abs }))
			end,
		})
		add({
			label = if many then locale.s("ds.file_tree.copy_relative_paths") else locale.s("ds.file_tree.copy_relative_path"),
			shortcut = "alt+shift+cmd+c",
			on_select = function()
				copy(table.concat(paths, "\n"), locale.s("ds.file_tree.copied_relative", { n = #paths }))
			end,
		})
		if n.dir and not many then
			add({ separator = true })
			add({ label = locale.s("ds.file_tree.expand_all_inside"), icon = "expand-arrows", shortcut = "alt+right", on_select = function()
				set_open_deep(id, true)
			end })
			add({ label = locale.s("ds.file_tree.collapse_all_inside"), icon = "collapse-arrows", shortcut = "alt+left", on_select = function()
				set_open_deep(id, false)
			end })
		end
		add({ separator = true })
		if not many then
			add({ label = locale.s("ds.file_tree.rename"), icon = "pen", shortcut = "F2", on_select = function()
				start_rename(id)
			end })
		end
		if not many and props.more_menu then
			local extra = props.more_menu(n.path, if n.dir then "folder" else "file")
			if #extra > 0 then
				add({ separator = true })
				for _, e in extra do
					add(e)
				end
				add({ separator = true })
			end
		end
		local trash = props.trash ~= false
		add({
			label = locale.s(if trash then "ds.file_tree.trash" else "ds.file_tree.delete", { n = #ids }),
			icon = "trash-bin-minimalistic",
			shortcut = "cmd+backspace",
			danger = true,
			confirm = if trash
				then (if many
					then locale.s("ds.file_tree.confirm_trash_many", { n = #ids })
					else locale.s("ds.file_tree.confirm_trash_one", { name = n.name }))
				else (if many
					then locale.s("ds.file_tree.confirm_delete_many", { n = #ids })
					else locale.s("ds.file_tree.confirm_delete_one", { name = n.name })),
			on_select = function()
				delete(ids, true)
			end,
		})
		return entries
	end
	local function area_menu(): { ContextMenu.Entry }
		return {
			{ label = locale.s("ds.file_tree.new_file"), icon = "document-add", on_select = function()
				create(false, 0)
			end },
			{ label = locale.s("ds.file_tree.new_folder"), icon = "folder", on_select = function()
				create(true, 0)
			end },
			{ separator = true },
			{ label = locale.s("ds.file_tree.collapse_all_folders"), icon = "collapse-arrows", on_select = collapse_all },
			{
				label = locale.s("ds.file_tree.show_ignored_files"),
				icon = "eye",
				checked = function(): boolean
					return show_ignored:get()
				end,
				on_select = function()
					show_ignored:set(not show_ignored:peek())
				end,
			},
			{ separator = true },
			{ label = locale.s("ds.file_tree.copy_path"), icon = "copy", on_select = function()
				copy(m.root or m.name, locale.s("ds.file_tree.copied", { n = 1 }))
			end },
		}
	end

	local typed, typed_at = "", 0
	local function visible_ids(): { number }
		return shape_peek().ids
	end
	local function step(by: number, extend: boolean)
		local s = shape_peek()
		local ids = s.ids
		if #ids == 0 then
			return
		end
		local i = s.index[cursor:peek()] or (if by > 0 then 0 else #ids + 1)
		local j = math.clamp(i + by, 1, #ids)
		while ids[j] == 0 and j > 1 and j < #ids do
			j += if by > 0 then 1 else -1
		end
		if ids[j] > 0 then
			go_to(ids[j], if extend then "extend" else "only")
		end
	end
	local function type_ahead(ch: string)
		local now = ui.now()
		local again = now - typed_at < TYPEAHEAD
		typed = if again then typed .. string.lower(ch) else string.lower(ch)
		typed_at = now
		say(typed)
		local ids = visible_ids()
		local s = shape_peek()
		local from = s.index[cursor:peek()] or 0
		local same = string.rep(string.sub(typed, 1, 1), #typed) == typed
		local start = if same or not again then from + 1 else math.max(from, 1)
		local q = if same then string.sub(typed, 1, 1) else typed
		for k = 0, #ids - 1 do
			local i = (start - 1 + k) % #ids + 1
			local id = ids[i]
			if id > 0 and nodes[id] and string.sub(nodes[id].lower, 1, #q) == q then
				go_to(id)
				return
			end
		end
	end
	local function on_key(e: any): boolean?
		if renaming:peek() > 0 then
			return nil
		end
		if e.editing then
			return nil
		end
		local id = cursor:peek()
		local n = if id > 0 then nodes[id] else nil
		local k = e.key
		if k == "ArrowDown" then
			step(1, e.shift)
		elseif k == "ArrowUp" then
			step(-1, e.shift)
		elseif k == "PageDown" or k == "PageUp" then
			step((if k == "PageDown" then 1 else -1) * math.max(1, math.floor((list_view.height or 0) / ROW) - 1), e.shift)
		elseif k == "Home" then
			local ids = visible_ids()
			if ids[1] then
				go_to(ids[1], if e.shift then "extend" else "only")
			end
		elseif k == "End" then
			local ids = visible_ids()
			local j = #ids
			while j > 0 and ids[j] == 0 do
				j -= 1
			end
			if j > 0 then
				go_to(ids[j], if e.shift then "extend" else "only")
			end
		elseif k == "ArrowRight" and n then
			if n.dir and e.alt then
				set_open_deep(id, true)
			elseif n.dir and not wants_open(id) then
				set_open(id, true)
			elseif n.dir and n.kids then
				local s = shape_peek()
				for _, kid in n.kids do
					if s.index[kid] then
						go_to(kid)
						break
					end
				end
			end
		elseif k == "ArrowLeft" and n then
			if n.dir and e.alt then
				set_open_deep(id, false)
			elseif n.dir and wants_open(id) then
				set_open(id, false)
			elseif n.parent > 0 then
				go_to(n.parent)
			end
		elseif k == "Enter" and e.cmd and n and props.on_open_new then
			open_new(id)
		elseif (k == "Enter" or k == " ") and n then
			open_file(id)
		elseif k == "F2" and n then
			start_rename(id)
		elseif k == "Backspace" and e.cmd and n then
			delete(targets(id))
		elseif e.cmd and k == "a" then
			selected = {}
			for _, i in visible_ids() do
				if i > 0 then
					selected[i] = true
				end
			end
			sel_v:set(sel_v:peek() + 1)
		elseif e.cmd and e.alt and k == "c" and n then
			local ps = paths_of(targets(id))
			for i, p in ps do
				ps[i] = absolute(p)
			end
			copy(table.concat(ps, "\n"), locale.s("ds.file_tree.copied", { n = #ps }))
		elseif k == "Escape" then
			if filter:peek() ~= "" then
				filter:set("")
			elseif id > 0 and #targets(id) > 1 then
				select_only(id)
			else
				return nil
			end
		elseif #k == 1 and not e.cmd and not e.ctrl and not e.alt and k ~= " " then
			type_ahead(k)
		else
			return nil
		end
		return true
	end

	local function guides(id: number): Node
		local n = nodes[id]
		if not n then
			return ui.div {}
		end
		local d = n.depth
		if d == 0 then
			return ui.div {}
		end
		local function last_kid(i: number): boolean
			local node = nodes[i]
			if not node or node.parent < 0 then
				return true
			end
			local p = node.parent
			local list = siblings(m, p)
			local s = shape_peek()
			for j = #list, 1, -1 do
				if s.index[list[j]] then
					return list[j] == i
				end
			end
			return true
		end
		return ui.canvas {
			absolute = true,
			left = 0,
			top = 0,
			w = PAD + INSET + d * INDENT + 1,
			h = ROW,
			pointer_events = "none",
			draw = function(c, _, h)
				shape()
				local cur = cursor:get()
				local here = if cur > 0 and nodes[cur] then (if nodes[cur].dir and wants_open(cur) and false then cur else nodes[cur].parent) else 0
				local i = id
				local mid = h / 2
				for level = d - 1, 0, -1 do
					local node = nodes[i]
					if not node or node.parent < 0 then
						break
					end
					local p = node.parent
					local x = PAD + INSET + level * INDENT + CHEV / 2
					local ink = if p == here then "$arbor.files.guide" else "$arbor.tree"
					local lastk = last_kid(i)
					if i == id then
						if lastk then
							c:stroke(
								ui.path():move(x, 0):line(x, mid - BEND):quad(x, mid, x + BEND, mid),
								ink,
								1
							)
						else
							c:line(x, 0, x, h, ink, 1)
						end
					elseif not lastk then
						c:line(x, 0, x, h, ink, 1)
					end
					i = p
				end
			end,
		}
	end
	local function name_node(id: number, strong: () -> boolean): Node
		local n = nodes[id]
		if not n then
			return ui.div {}
		end
		local text_ref, clip_ref = ui.ref(), ui.ref()
		local function ink(): string
			if props.revision then
				props.revision:get()
			end
			local st = if n.dir then nil else n.status
			if st then
				return `$arbor.git.{st}`
			end
			return if strong() then "$text.primary" else "$text.secondary"
		end
		local inner: Node
		local where = if hits[id] and marking.mode ~= "path" then matched(n.lower, marking.q) else nil
		if where and #where > 0 and applied:peek() ~= "" then
			local spans: RichProps = {}
			local mark: { [number]: boolean } = {}
			for _, w in where do
				mark[w] = true
			end
			local run, run_on = "", false
			local function flush()
				if run ~= "" then
					spans[#spans + 1] = if run_on
						then ui.span { run, literal = true, color = "$arbor.match.ink", bg = "$arbor.match.wash", weight = MATCH_WEIGHT }
						else ui.span { run, literal = true }
				end
				run = ""
			end
			for i = 1, #n.name do
				local on = mark[i] == true
				if on ~= run_on then
					flush()
					run_on = on
				end
				run ..= string.sub(n.name, i, i)
			end
			flush()
			spans.ref = text_ref
			spans.shrink = 0
			spans.text_size = "$font.size.md"
			spans.color = ink
			inner = ui.rich(spans)
		else
			inner = ui.text {
				n.name,
				literal = true,
				ref = text_ref,
				shrink = 0,
				text_size = "$font.size.md",
				color = ink,
			}
		end
		return ui.row {
			ref = clip_ref,
			grow = 1,
			min_w = 0,
			overflow = "hidden",
			items = "center",
			fade_x = function()
				local over = (text_ref.width or 0) > (clip_ref.width or 0) + 0.5
				return { 0, if over then 24 else 0 }
			end,
			inner,
		}
	end
	local function status_node(id: number): Node?
		local n = nodes[id]
		if n.dir then
			local r = n.roll
			if not r then
				return nil
			end
			return ui.div {
				role = "img",
				label = locale.t(HOLDS[r]),
				w = 16,
				h = 16,
				shrink = 0,
				items = "center",
				justify = "center",
				tooltip = locale.s(HOLDS[r]),
				ui.div { w = 6, h = 6, rounded = "$radius.full", bg = `$arbor.git.{r}`, opacity = 0.9 },
			}
		end
		local st = n.status
		if not st then
			return nil
		end
		return ui.text {
			LETTER[st],
			tooltip = locale.s(SAID[st]),
			w = 16,
			shrink = 0,
			align = "center",
			text_size = "$font.size.xs",
			weight = "$font.weight.semibold",
			color = `$arbor.git.{st}`,
			tabular = true,
		}
	end
	local function chevron(id: number): Node
		local turned = motion.tween(
			ui.computed(function(): number
				version:get()
				return if wants_open(id) then 90 else 0
			end),
			{ duration = OPEN, ease = "out(3)" }
		)
		return ui.div {
			w = CHEV,
			h = CHEV,
			shrink = 0,
			items = "center",
			justify = "center",
			color = "$text.tertiary",
			rotate = turned,
			Icon { name = "alt-arrow-right", size = 12 },
		}
	end
	local function rename_field(id: number): Node
		local n = nodes[id]
		local text = ui.use_state(n.name)
		local field = ui.ref()
		return ui.column {
			grow = 1,
			min_w = 0,
			relative = true,
			ui.input(EditorMenu.on({
				ref = field,
				value = text,
				label = if id == creating
					then locale.t(if n.dir then "ds.file_tree.new_folder_name" else "ds.file_tree.new_file_name")
					else locale.t("ds.file_tree.rename_named", { name = n.name }),
				placeholder = if id == creating then locale.t(if n.dir then "ds.file_tree.folder_name" else "ds.file_tree.file_name") else nil,
				w_full = true,
				h = ROW - 4,
				px = "$space.1",
				py = 0,
				text_size = "$font.size.md",
				rounded = "$radius.sm",
				bg = "$surface.sunken",
				border = 1,
				border_color = function(): string
					return if rename_error:get() ~= "" then "$danger" else "$focus.ring"
				end,
				on_mount = function(el)
					ui.after(0, function()
						el:focus()
						local dot = string.find(n.name, "%.[^%.]*$")
						local stop = if dot and dot > 1 and not n.dir then dot - 1 else #n.name
						el:set_selection(0, utf8.len(string.sub(n.name, 1, stop)) or stop)
					end)
				end,
				on_key = function(e): boolean?
					if e.key == "Enter" then
						end_rename(true, text:peek())
						return true
					elseif e.key == "Escape" then
						end_rename(false)
						return true
					end
					rename_error:set("")
					return nil
				end,
				on_blur = function()
					if renaming:peek() ~= id then
						return
					end
					local t = text:peek()
					if t ~= n.name and name_problem(m, n.parent, t, id) == nil then
						end_rename(true, t)
					else
						end_rename(false)
					end
				end,
			})),
		}
	end

	local function drop_target(id: number): number
		if id <= 0 then
			return -1
		end
		local n = nodes[id]
		if not n or n.parent < 0 then
			return -1
		end
		if n.dir then
			return id
		end
		return if n.parent > 0 then n.parent else -1
	end
	local function can_drop(payload: any, into: number): boolean
		if type(payload) ~= "table" or not payload.tree_files then
			return false
		end
		local folder = if into == -1 then 0 else into
		for _, id in payload.tree_files do
			local n = nodes[id]
			if not n or n.parent < 0 or n.parent == folder then
				return false
			end
			if folder > 0 and within(m, folder, id) then
				return false
			end
		end
		return true
	end
	local function in_drop(id: number): boolean
		local d = drop_at:get()
		if d <= 0 then
			return false
		end
		return within(m, id, d)
	end

	local function row(id: number, index: State<number>): Node
		if id == 0 then
			return ui.div { w_full = true }
		end
		local n = nodes[id]
		if not n then
			return ui.div { w_full = true }
		end
		local hovered = ui.use_state(false)
		local ref = ui.ref()
		row_refs[id] = ref
		local function sel(): boolean
			return is_selected(id)
		end
		local function strong(): boolean
			return sel() or active:get() == n.path
		end
		local function sel_at(i: number): boolean
			local s = shape()
			local other = s.ids[i]
			return other ~= nil and other > 0 and is_selected(other)
		end
		local function joined_up(): boolean
			return sel() and sel_at(index:get() - 1)
		end
		local function joined_down(): boolean
			return sel() and sel_at(index:get() + 1)
		end
		local wash = ui.div {
			absolute = true,
			left = 0,
			right = 0,
			top = function(): number
				return if joined_up() then 0 else 1
			end,
			bottom = function(): number
				return if joined_down() then 0 else 1
			end,
			bg = function(): string
				if drop_at:get() == id then
					return "$arbor.files.drop"
				end
				if sel() then
					return if focused:get() then "$arbor.selected.flat.bg" else "$hover"
				end
				if active:get() == n.path then
					return "$hover"
				end
				if in_drop(id) then
					return "$arbor.files.drop"
				end
				return if hovered:get() then "$hover" else "#00000000"
			end,
			pointer_events = "none",
		}
		local x0 = PAD + INSET + n.depth * INDENT
		local content = ui.row {
			absolute = true,
			left = x0,
			right = PAD + INSET,
			top = 0,
			h = ROW,
			items = "center",
			gap = "$arbor.space.tight",
			opacity = if n.ignored then 0.5 else 1,
			ui.row {
				shrink = 0,
				items = "center",
				if n.dir then chevron(id) else ui.div { w = CHEV, shrink = 0 },
				FileIcon { name = n.name, dir = n.dir, size = ICON },
			},
			ui.presence(function(): string
				return if renaming:get() == id then "rename" else "name"
			end, function(mode: string): Node
				return if mode == "rename" then rename_field(id) else name_node(id, strong)
			end, { grow = 1, min_w = 0, h_full = true, items = "center" }),
			ui.show(function(): boolean
				return renaming:get() ~= id
			end, ui.presence(function(): string
				if props.revision then
					props.revision:get()
				end
				local n2 = nodes[id]
				if not n2 then
					return ""
				end
				return if n2.dir then `d:{n2.roll or ""}` else `f:{n2.status or ""}`
			end, function(_key: string): Node
				return status_node(id) or ui.div {}
			end, { shrink = 0, items = "center" })),
		}
		local body = ui.div {
			ref = ref,
			w_full = true,
			h = ROW,
			relative = true,
			focusable = true,
			role = "treeitem",
			label = n.name,
			class = "file-row",
			provide = { file = token.file(n.path) },
			focus = { border = 0 },
			cursor = "default",
			on_hover = function(inside: boolean)
				hovered:set(inside)
			end,
			on_focus = function()
				focused:set(true)
				if cursor:peek() ~= id and not selected[id] then
					select_only(id)
				end
			end,
			on_blur = function()
				focused:set(false)
			end,
			on_press = function(e)
				if renaming:peek() == id then
					return
				end
				if e.clicks and e.clicks >= 2 then
					return
				end
				if e.cmd then
					toggle_selected(id)
				elseif e.shift then
					select_range(id)
				elseif not selected[id] then
					select_only(id)
				end
			end,
			on_aux_click = function(e)
				if e.button == "middle" and renaming:peek() ~= id then
					open_new(id)
				end
			end,
			on_click = function(e)
				if renaming:peek() == id or e.cmd or e.shift then
					return
				end
				select_only(id)
				if n.dir and e.alt then
					set_open_deep(id, not wants_open(id))
				else
					open_file(id)
				end
			end,
			on_drag = function()
				if renaming:peek() == id then
					return nil
				end
				local ids = targets(id)
				local live: { number } = {}
				for _, i in ids do
					local node = nodes[i]
					if node and node.parent >= 0 then
						table.insert(live, i)
					end
				end
				if #live == 0 then
					return nil
				end
				dragging:set(true)
				return { tree_files = live, paths = paths_of(live), root = m.root }
			end,
			drag_preview = function(payload: any)
				local count = #payload.tree_files
				local first = nodes[payload.tree_files[1]]
				if not first then
					return ui.div {}
				end
				local card: ContainerProps = {
					h = ROW,
					px = "$space.2",
					gap = "$arbor.space.tight",
					items = "center",
					rounded = "$radius.md",
					FileIcon { name = first.name, dir = first.dir, size = ICON },
					FadeText {
						if count > 1 then `{count} items` else first.name,
						literal = true,
						text_size = "$font.size.md",
						color = "$text.primary",
						max_w = 220,
					},
				}
				glass.style(card, "menu")
				return ui.row(card)
			end,
			drag_preview_anchor = { 0, 0.5 },
			drag_preview_offset = { 12, 0 },
			drag_export = function(payload: any)
				local files: { string } = {}
				for _, i in payload.tree_files do
					local node = nodes[i]
					if node and node.parent >= 0 then
						table.insert(files, absolute(node.path))
					end
				end
				return { text = table.concat(files, "\n"), files = if m.root then files else nil }
			end,
			on_drag_end = function()
				dragging:set(false)
				drop_at:set(0)
			end,
			drop_when = function(payload: any): boolean
				return can_drop(payload, drop_target(id))
			end,
			on_drag_over = function(payload: any, e)
				drag_y = e.y
				drop_at:set(drop_target(id))
			end,
			on_drag_leave = function()
				if drop_at:peek() == drop_target(id) then
					drop_at:set(0)
				end
			end,
			on_drop = function(payload: any)
				local into = drop_target(id)
				drop_at:set(0)
				local problem = move(payload.tree_files, if into == -1 then 0 else into)
				if problem then
					say(problem)
				end
			end,
			on_drag_spring = if n.dir
				then function(): boolean
					if not wants_open(id) then
						set_open(id, true)
						return true
					end
					return false
				end
				else nil,
			wash,
			guides(id),
			content,
		}
		return ContextMenu {
			label = `{n.name} actions`,
			ring = "$radius.md",
			w_full = true,
			h = function(): number
				local s = shape()
				local i = s.index[id]
				return if i then heights:get()[i] or ROW else ROW
			end,
			overflow = function(): string
				return if renaming:get() == id then "visible" else "hidden"
			end,
			opacity = function(): number
				local s = shape()
				local i = s.index[id]
				local chain = if i then s.chain[i] else nil
				if not chain then
					return 1
				end
				local t = clock:get()
				local o = 1
				for _, f in chain do
					o *= value(f.o, t)
				end
				return o
			end,
			items = function()
				return menu_for(id)
			end,
			body,
		}
	end

	type Stuck = { id: number, row: number, y: number }
	local stuck = ui.computed(function(): { Stuck }
		local s = shape()
		local o = list_offset:get()
		heights:get()
		local out: { Stuck } = {}
		if #s.ids == 0 or o <= 0 then
			return out
		end
		local chain: { number } = {}
		while #chain < MAX_STICKY do
			local r = row_at(o + #chain * ROW)
			local id = s.ids[r]
			while id == 0 and r > 1 do
				r -= 1
				id = s.ids[r]
			end
			if id <= 0 then
				break
			end
			local up: { number } = {}
			local start_node = nodes[id]
			local p = if start_node then start_node.parent else 0
			while p > 0 do
				table.insert(up, 1, p)
				local pn = nodes[p]
				if not pn then
					break
				end
				p = pn.parent
			end
			local nxt = up[#chain + 1]
			if not nxt or not s.index[nxt] then
				break
			end
			if top_of(s.index[nxt]) >= o + #chain * ROW then
				break
			end
			table.insert(chain, nxt)
		end
		for k, id in chain do
			local i = s.index[id]
			local bottom = top_of(s.ends[id] or (#s.ids + 1)) - o
			table.insert(out, { id = id, row = i, y = math.min((k - 1) * ROW, bottom - ROW) })
		end
		return out
	end)
	local function stuck_row(id: number): Node
		local function k_of(): number
			for k, st in stuck:get() do
				if st.id == id then
					return k
				end
			end
			return 0
		end
		local n = nodes[id]
		local x0 = PAD + INSET + n.depth * INDENT
		return ui.div {
			absolute = true,
			left = 0,
			right = 0,
			h = ROW,
			top = function(): number
				local st = stuck:get()[k_of()]
				return if st then st.y else -ROW
			end,
			clip_inset = function(): { number }
				local st = stuck:get()
				local k = k_of()
				local me, above = st[k], st[k - 1]
				local cut = if me and above then math.max(0, above.y + ROW - me.y) else 0
				return { cut, 0, 0, 0 }
			end,
			cursor = "pointer",
			label = locale.t("ds.file_tree.go_to", { name = n.name }),
			on_click = function()
				local i = shape_peek().index[id]
				if i then
					list_offset:set(math.max(0, top_of(i) - (k_of() - 1) * ROW))
				end
				go_to(id)
			end,
			hover = { bg = "$hover" },
			ui.row {
				absolute = true,
				left = x0,
				right = PAD + INSET,
				top = 0,
				h = ROW,
				items = "center",
				gap = "$arbor.space.tight",
				ui.row {
					shrink = 0,
					items = "center",
					ui.div {
						w = CHEV,
						h = CHEV,
						items = "center",
						justify = "center",
						color = "$text.tertiary",
						rotate = 90,
						Icon { name = "alt-arrow-right", size = 12 },
					},
					FileIcon { name = n.name, dir = true, size = ICON },
				},
				name_node(id, function(): boolean
					return false
				end),
			},
		}
	end
	local stack_ids = ui.computed(function(): { number }
		local st = stuck:get()
		local out: { number } = {}
		for j = #st, 1, -1 do
			table.insert(out, st[j].id)
		end
		return out
	end)
	local sticky = ui.div {
		absolute = true,
		left = 0,
		right = 0,
		top = 0,
		pointer_events = "none",
		ui.each(stack_ids, stuck_row, {
			key = function(id: number): number
				return id
			end,
		}),
		ui.show(
			function(): boolean
				return #stuck:get() > 0
			end,
			ui.div {
				absolute = true,
				left = 0,
				right = 0,
				h = 1,
				bg = "$border",
				top = function(): number
					local st = stuck:get()
					local last = st[#st]
					return if last then last.y + ROW else 0
				end,
			}
		),
	}

	local function step_scroll(): boolean
		local view = list_view:peek()
		local y = drag_y
		if not view or not y then
			return true
		end
		local top = view.y or 0
		local bottom = top + (view.height or 0)
		local d = 0
		if y < top + SCROLL_BAND then
			d = -SCROLL_MAX * math.clamp((top + SCROLL_BAND - y) / SCROLL_BAND, 0, 1)
		elseif y > bottom - SCROLL_BAND then
			d = SCROLL_MAX * math.clamp((y - (bottom - SCROLL_BAND)) / SCROLL_BAND, 0, 1)
		end
		if d ~= 0 then
			local most = math.max(0, total() - (view.height or 0))
			list_offset:set(math.clamp(list_offset:peek() + d, 0, most))
		end
		return true
	end
	ui.effect(function()
		if dragging:get() then
			ui.every(16, step_scroll)
		end
	end)

	local function stack_bottom(): number
		local st = stuck:get()
		local last = st[#st]
		return if last then math.max(0, last.y + ROW) else 0
	end
	local list = ui.list {
		ref = list_view,
		clip_inset = function(): { number }
			local bottom = stack_bottom()
			return { if bottom > 0 then bottom + 1 else 0, 0, 0, 0 }
		end,
		w_full = true,
		grow = 1,
		h = 0,
		offset = list_offset,
		on_wheel = function(): boolean?
			wanted = nil
			return nil
		end,
		overscan = 4,
		heights = function(): { number }
			return heights:get()
		end,
		key = function(i: number): string
			local s = shape_peek()
			local id = s.ids[i]
			if id == 0 then
				return `rest:{i}`
			end
			return tostring(id)
		end,
		row = function(key: string, index: State<number>): Node
			local id = tonumber(key) or 0
			return row(id, index)
		end,
		row_text = function(i: number): string
			local id = shape_peek().ids[i]
			local n = if id and id > 0 then nodes[id] else nil
			return if n then n.name else ""
		end,
		fade = function(): { number }
			local o = list_offset:get()
			heights:get()
			local over = math.max(0, total() - (list_view.height or 0))
			local top_fade = if #stuck:get() > 0 then 0 else math.min(o, 12)
			return { top_fade, math.min(math.max(0, over - o), 12) }
		end,
		drop_when = function(payload: any): boolean
			return can_drop(payload, -1)
		end,
		on_drag_over = function(payload: any, e)
			drag_y = e.y
			local view = list_view:peek()
			if view and e.y - (view.y or 0) + list_offset:peek() >= total() then
				drop_at:set(-1)
			end
		end,
		on_drop = function(payload: any)
			local here = drop_at:peek()
			drop_at:set(0)
			if here ~= -1 then
				return
			end
			local problem = move(payload.tree_files, 0)
			if problem then
				say(problem)
			end
		end,
	}

	local filter_ref = ui.ref()
	local function tool(key: string, icon: Icon.Name | () -> Icon.Name, on_click: () -> (), on: (() -> boolean)?): Node
		local button: IconButtonModule.Props = {
			label = locale.t(key),
			tooltip = locale.s(key),
			icon = icon,
			size = "lg",
			tone = (function(): string
				return if on and on() then "normal" else "quiet"
			end) :: any,
			tooltip_side = "bottom",
			on_click = on_click,
		}
		if floating then
			button.rounded = ui.raw(control.nest(FLOAT_CORNER, 1, BAND_ROOM), "concentric with the floating panel's corner")
		end
		return IconButton(button)
	end
	local function lead(): number
		local l = props.lead
		return if type(l) == "function" then l() else (l or 0)
	end
	local as_band = props.head ~= nil
	local field = ui.row {
		id = "files-header",
		w_full = true,
		h = props.head or 32,
		pl = function(): any
			return ui.raw(PAD + lead(), "the list's inset, past the room kept for the pane's control")
		end,
		pr = ui.raw(if as_band then BAND_ROOM else PAD, "as far from the end as the field is from the band's top and foot"),
		pb = if as_band then nil else "$space.1",
		border_sides = if as_band and not props.head_cut then { 0, 0, 1, 0 } else nil,
		border_color = "$border.subtle",
		gap = "$space.1",
		items = "center",
		shrink = 0,
		ui.row {
			grow = 1,
			min_w = 0,
			h = if as_band then "$arbor.icon_button.lg" else nil,
			h_full = if as_band then nil else true,
			px = "$space.2",
			gap = "$space.2",
			items = "center",
			rounded = if as_band then ui.raw(control.nest(if floating then FLOAT_CORNER else "$radius.xl", 1, BAND_ROOM), "concentric with the pane: its corner less its edge and the band's room") else "$radius.md",
			bg = "$arbor.secondary.bg",
			color = "$text.tertiary",
			Icon { name = "search", size = 14 },
			ui.input(EditorMenu.on({
				ref = filter_ref,
				value = filter,
				label = locale.t("ds.file_tree.filter"),
				placeholder = locale.t("ds.file_tree.filter"),
				grow = 1,
				h = 28,
				px = 0,
				py = 0,
				bg = "#00000000",
				border = 0,
				text_size = "$font.size.md",
				focus = { border = 0 },
				on_key = function(e): boolean?
					if e.key == "Escape" then
						if filter:peek() ~= "" then
							filter:set("")
						else
							local c = cursor:peek()
							local first = shape_peek().ids[1] or 0
							go_to(if c > 0 and shape_peek().index[c] then c else first)
						end
						return true
					elseif e.key == "ArrowDown" or e.key == "Enter" then
						local s = shape_peek()
						for _, id in s.ids do
							if id > 0 and nodes[id] and (applied:peek() == "" or (hits[id] and not nodes[id].dir)) then
								if e.key == "Enter" then
									go_to(id)
									open_file(id)
								else
									go_to(id)
								end
								break
							end
						end
						return true
					end
					return nil
				end,
			})),
			ui.show(function(): boolean
				return filter:get() ~= ""
			end, ui.row {
				gap = "$space.1",
				items = "center",
				shrink = 0,
				ui.text {
					function(): string
						local c = match_count:get()
						return if c == 1 then "1 file" else `{c} files`
					end,
					text_size = "$font.size.xs",
					color = "$text.tertiary",
					tabular = true,
				},
				IconButton {
					label = locale.t("ds.file_tree.clear_filter"),
					tooltip = locale.s("common.clear"),
					tone = "quiet",
					size = "sm",
					w = 18,
					h = 18,
					rounded = ui.raw(control.nest("$radius.md", 5), "concentric with the field: its corner less the room round the ×"),
					on_click = function()
						filter:set("")
					end,
					Icon { name = "close", size = 12 },
				},
			}, ui.div {
				shrink = 0,
				Kbd { text = "/", tone = "quiet" },
			}),
		},
		ui.row {
			hook = if props.hooks then props.hooks.tools else nil,
			gap = "$arbor.space.hair",
			items = "center",
			shrink = 0,
			tool("ds.file_tree.show_ignored_files", function(): Icon.Name
				return if show_ignored:get() then "eye" else "eye-closed"
			end, function()
				show_ignored:set(not show_ignored:peek())
			end, function(): boolean
				return show_ignored:get()
			end),
			tool("ds.file_tree.collapse_all_folders", "collapse-arrows", collapse_all),
		},
	}

	local empty = ui.show(function(): boolean
		return #shape().ids == 0 and not (props.loading and props.loading())
	end, ui.column {
		absolute = true,
		left = 0,
		right = 0,
		top = 24,
		items = "center",
		gap = "$space.2",
		px = "$space.4",
		ui.text {
			function(): string
				local q = applied:get()
				if q ~= "" then
					return locale.s("ds.file_tree.no_match", { q = q })
				end
				return locale.s("ds.file_tree.empty")
			end,
			literal = true,
			text_size = "$font.size.md",
			color = "$text.secondary",
			align = "center",
			wrap = true,
		},
		ui.show(function(): boolean
			return filter:get() ~= ""
		end, ui.button {
			label = locale.t("ds.file_tree.clear_filter"),
			h = 24,
			px = "$space.2",
			rounded = "$radius.lg",
			bg = "$arbor.secondary.bg",
			hover = { bg = "$arbor.secondary.hover" },
			active = { bg = "$arbor.secondary.active" },
			on_click = function()
				filter:set("")
			end,
			ui.text { locale.t("ds.file_tree.clear_filter"), text_size = "$font.size.sm", color = "$text.secondary" },
		}),
	})

	local rename_err = ui.show(function(): boolean
		return renaming:get() > 0 and rename_error:get() ~= ""
	end, ui.div {
		absolute = true,
		left = function(): number
			local id = renaming:get()
			local n = nodes[id]
			return if n then PAD + INSET + n.depth * INDENT + CHEV + ICON else 0
		end,
		right = PAD,
		top = function(): number
			heights:get()
			local i = shape().index[renaming:get()]
			return if i then top_of(i) + ROW - list_offset:get() else 0
		end,
		px = "$space.2",
		py = "$space.1",
		rounded = "$radius.sm",
		bg = "$arbor.menu.solid",
		border = 1,
		border_color = "$danger",
		shadow = "$shadow.md",
		pointer_events = "none",
		ui.text { function(): string
			return rename_error:get()
		end, text_size = "$font.size.sm", color = "$danger", literal = true, wrap = true },
	})

	local foot_note = ui.div {
		absolute = true,
		left = 0,
		right = 0,
		bottom = 8,
		items = "center",
		pointer_events = "none",
		ui.presence(function(): string?
			return if note:get() == "" then nil else "note"
		end, function(): Node
			local said = note:peek()
			local note_props = glass.style({
				h = 22,
				px = "$space.2",
				items = "center",
				rounded = "$radius.md",
				ui.text {
					function(): string
						local t = note:get()
						if t ~= "" then
							said = t
						end
						return said
					end,
					text_size = "$font.size.sm",
					color = "$text.secondary",
				},
			}, "menu")
			note_props.shadow = "$shadow.md"
			return ui.row(note_props)
		end, {
			enter = motion.transition({ opacity = { 0, 1 }, y = { 4, 0 }, duration = 140 }),
			exit = motion.transition({ opacity = 0, duration = 160 }),
		}),
	}

	local box: { [any]: any } = {}
	for k, v in props do
		if not BOX_KEYS[k] then
			box[k] = v
		end
	end
	box.ref = root_ref
	local head_node: Node? = if props.search ~= false then field else nil
	if head_node and props.head_cut then
		local head_cut = props.head_cut
		local band_w = ui.use_state(if type(props.w) == "number" then props.w else 0)
		local function cut(): number
			return math.clamp(head_cut(), 0, band_w:get())
		end
		head_node = ui.div {
			relative = true,
			w_full = true,
			h = props.head or 32,
			shrink = 0,
			border_sides = if as_band then { 0, 0, 1, 0 } else nil,
			border_color = "$border.subtle",
			on_resize = function(size: { w: number, h: number })
				if math.abs(band_w:peek() - size.w) >= 0.5 then
					band_w:set(size.w)
				end
			end,
			ui.div {
				absolute = true,
				top = 0,
				bottom = 0,
				left = cut,
				w = function(): number
					return math.max(0, band_w:get() - cut())
				end,
				overflow = "hidden",
				fade_x = { HEAD_FADE, 0 },
				ui.div {
					absolute = true,
					top = 0,
					bottom = 0,
					left = function(): number
						return -cut()
					end,
					w = function(): number
						return band_w:get()
					end,
					field,
				},
			},
		}
	end
	box[#box + 1] = head_node
	box[#box + 1] = ContextMenu {
		label = locale.t("ds.file_tree.actions") :: any,
		w_full = true,
		grow = 1,
		h = 0,
		items = function()
			return area_menu()
		end,
		ui.column {
			w_full = true,
			h_full = true,
			relative = true,
			id = "file-tree",
			role = "tree",
			label = m.name,
			focus_group = "vertical",
			on_key = function(e): boolean?
				if (e.key == "/" or (e.cmd and e.key == "f")) and not e.editing then
					local f = filter_ref:peek()
					if f then
						f:focus()
						return true
					end
				end
				return on_key(e)
			end,
			list,
			sticky,
			empty,
			rename_err,
			foot_note,
			Rail {
				id = "file-tree-rail",
				offset = list_offset,
				extent = function(): number
					heights:get()
					return total()
				end,
				view = function(): number
					return list_view.height or 0
				end,
			},
		},
	}
	return ui.column(box)
end

local made = ui.component(component)
return setmetatable(M, {
	__call = function(_, props: Props): Node
		return made(props)
	end,
})
]=],
		["apps/zgx/ui/ds/files_pane.luau"] = [[
local FileTree = require("@self/file_tree")
local FileViewer = require("@self/file_viewer")
local SidebarIcon = require("@self/sidebar_icon")
local IconButton = require("@self/icon_button").IconButton
local motion = require("@self/motion")
local locale = require("@self/locale")

export type Props = {
	shown: State<boolean>,
	tree: FileTree.Props,
	viewer: FileViewer.Props,
	head: FileViewer.Head?,
	width: number?,
	room: State<number>?,
	commands: { [string]: () -> () }?,
	over: State<boolean>?,
	[any]: any,
}

local OWN = { shown = true, tree = true, viewer = true, head = true, width = true, commands = true, room = true, over = true, children = true }

local SLIDE = { duration = 260, ease = "out(3)" }
local INK = { duration = 160 }
local KEYS = "cmd+shift+e"
local FILE_LEAST = 240

local function num(token: string, fallback: number): number
	return (ui.theme.get(token) :: number?) or fallback
end

local M = {}
M.keys = KEYS

local made = ui.component(function(props: Props): Node
	local shown = props.shown
	local tree_w = props.width or num("arbor.files.tree", 288)
	local head_h = num(if props.head == "stack" then "arbor.files.stack" else "arbor.files.head", 40)
	local square = num("arbor.icon_button.lg", 28)
	local pad = num("space.2", 8)
	local lead_w = pad + square + pad

	local room = props.room or ui.use_state(0)
	local settled = false
	local doc = props.viewer.doc :: any
	local function open_doc(): any
		return if type(doc) == "function" then doc() else doc:get()
	end
	local function narrow(): boolean
		local w = room:get()
		return w > 0 and w < tree_w + FILE_LEAST
	end
	local over = props.over or ui.use_state(false)
	local function overlaying(): boolean
		return narrow() and open_doc() ~= nil
	end
	local function out(): boolean
		if open_doc() == nil then
			return true
		end
		return if overlaying() then over:get() else shown:get()
	end
	local function whole(): boolean
		return out() and narrow()
	end
	local was_open: string? = nil
	do
		local d = open_doc()
		was_open = if type(d) == "table" then d.path else nil
	end
	ui.effect(function()
		local d = open_doc()
		local path = if type(d) == "table" then d.path else nil
		if path ~= was_open then
			was_open = path
			if over:peek() then
				over:set(false)
			end
		end
	end)
	ui.effect(function()
		if not narrow() and over:peek() then
			over:set(false)
		end
	end)
	local function dock_target(): number
		return if whole() then room:get() elseif out() then tree_w else 0
	end
	local dock_w = ui.use_state(dock_target())
	local dock_easing: any = nil
	local was_whole = whole()
	local was_narrow = narrow()
	ui.effect(function()
		local to = dock_target()
		local now_whole = whole()
		local follows = now_whole and was_whole
		was_whole = now_whole
		local now_narrow = narrow()
		if now_narrow ~= was_narrow then
			follows = true
		end
		was_narrow = now_narrow
		if dock_easing then
			dock_easing:cancel()
			dock_easing = nil
		end
		if not settled or follows then
			dock_w:set(to)
		else
			dock_easing = anime.animate(dock_w, motion.params({ value = to, duration = SLIDE.duration, ease = SLIDE.ease }))
		end
	end)
	local lit = ui.use_state(out())
	local ink = ui.use_state(if out() then 1 else 0)
	local fading: any = nil
	ui.effect(function()
		local on = out()
		lit:set(on)
		if fading then
			fading:cancel()
			fading = nil
		end
		local to = if on then 1 else 0
		if settled then
			fading = anime.animate(ink, motion.params({ value = to, duration = INK.duration }))
		else
			ink:set(to)
		end
	end)
	local function toggle()
		if overlaying() then
			over:set(not over:peek())
		else
			shown:set(not shown:peek())
		end
	end
	if props.commands then
		props.commands.toggle = toggle
	end

	local function tree_now(): number
		return math.max(tree_w, dock_w:get())
	end
	local function tree_props(): FileTree.Props
		local tp: FileTree.Props = table.clone(props.tree)
		local opened = props.tree.on_open
		tp.on_open = function(path: string)
			if over:peek() then
				over:set(false)
			end
			if opened then
				opened(path)
			end
		end
		tp.head = head_h
		tp.lead = lead_w
		tp.head_cut = function(): number
			return pad + square - (dock_w:get() - tree_now())
		end
		tp.w = tree_now :: any
		tp.h_full = true
		return tp
	end
	local function beside(): Node
		return ui.column {
			id = "files-tree-beside",
			absolute = true,
			left = 0,
			top = 0,
			bottom = 0,
			w = tree_now,
			x = function(): number
				return dock_w:get() - tree_now()
			end,
			opacity = function(): number
				return ink:get()
			end,
			pointer_events = function(): PointerEvents
				return if dock_w:get() > 0.5 then "auto" else "none"
			end,
			FileTree(tree_props()),
			ui.div {
				absolute = true,
				right = 0,
				top = head_h,
				bottom = 0,
				w = 1,
				bg = "$border.subtle",
				opacity = function(): number
					return if dock_w:get() >= room:get() - 0.5 then 0 else 1
				end,
			},
		}
	end
	local tree = ui.div { absolute = true, left = 0, top = 0, right = 0, bottom = 0, pointer_events = "none", beside() }

	local viewer_props: FileViewer.Props = table.clone(props.viewer)
	viewer_props.head = props.head
	viewer_props.lead = function(): number
		return math.max(0, lead_w - dock_w:get())
	end
	viewer_props.grow = 1
	viewer_props.min_w = 0
	viewer_props.h_full = true
	viewer_props.opacity = function(): number
		local open = if type(doc) == "function" then doc() else doc:get()
		return if open then 1 else math.clamp((room:get() - dock_w:get() - 100) / 100, 0, 1)
	end

	local toggle_button = ui.div {
		absolute = true,
		z = 3,
		left = pad,
		top = (head_h - square) / 2,
		IconButton {
			label = locale.t("ds.files_pane.toggle_tree"),
			tooltip = locale.s("ds.files_pane.toggle_tree_tip", { keys = ui.shortcut_text(KEYS) }),
			tooltip_side = "bottom",
			size = "lg",
			tone = "quiet",
			on_click = toggle,
			SidebarIcon { open = lit, size = 16 },
		},
	}

	local box: { [any]: any } = {}
	for k, v in props :: any do
		if not OWN[k] then
			box[k] = v
		end
	end
	box.relative = true
	box.overflow = "hidden"
	box.on_resize = function(size: { w: number, h: number })
		if math.abs(room:peek() - size.w) >= 0.5 then
			room:set(size.w)
		end
		if not settled then
			ui.after(0, function()
				settled = true
			end)
		end
	end
	box.on_key = function(e): boolean?
		if e.cmd and e.shift and not e.alt and not e.ctrl and string.lower(e.key) == "e" then
			toggle()
			return true
		end
		return nil
	end
	box[#box + 1] = ui.div {
		shrink = 0,
		h_full = true,
		w = dock_w,
	}
	box[#box + 1] = toggle_button
	box[#box + 1] = tree
	box[#box + 1] = FileViewer(viewer_props)
	return ui.row(box)
end)

type FilesPane = typeof(M) & ((props: Props) -> Node)
local FilesPane: FilesPane = setmetatable(M, {
	__call = function(_, props: Props): Node
		return made(props)
	end,
}) :: any
return FilesPane
]],
		["apps/zgx/ui/panel_route_fixture.luau"] = [[
local ds = require("@ds")
-- Closed until a test opens it, or asks for the default (main_screen.test.luau).
require("@app/screens/settings/prefs").open_panel_with_task:set(false)
ds.setup()
local route = require("@app/screens/shell/route")
route.open_session("unresolved")

local Panel = require("@app/screens/panel")
ui.command { id = "test.new_chat", title = "New Chat", run = function()
	route.new_chat("none")
end }

return Panel.Panel { no_project = true, w_full = true, h_full = true }
]],
		["apps/zgx/ui/screens/chat/composer_place.luau"] = [[
-- Placement only: dimensions come from the composer's size contract.

local M = {}

function M.new_offset(page: number, rest: number, presented: number, foot: number, hero_offset: number): number
	local centered = hero_offset - rest / 2
	return if page > 0 then math.min(centered, page / 2 - foot - presented) else centered
end

function M.dock_offset(page: number, rest: number, presented: number, foot: number, hero_offset: number): number
	return page / 2 + M.new_offset(page, rest, presented, foot, hero_offset) + presented - (page - foot)
end

return M
]],
	},
}
