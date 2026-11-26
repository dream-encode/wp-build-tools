# Changelog

## [NEXT_VERSION] - [UNRELEASED]
* BUG: Release - Update the content hash in `composer.lock` when the version in `composer.json` is bumped. The version is part of that hash, so every release left Composer reporting the lock file as out of date. A lock file that was already out of date before the bump is left as it is.
* TSK: Tests - Add `tests/test-composer-lock-hash.sh`.

## [0.11.1] - 2026-11-06
* BUG: Release - Stop before making any change when the current branch is not `development` or `hotfix`, or when `main` does not exist. A repository with no `main` stopped at the merge step, after the tag and GitHub release, and the branch check ran after the POT commit.

## [0.11.0] - 2026-11-06
* FEA: Release - Add `wp-release --dry-run <patch|minor|major|hotfix>`. It reports the branch, upstream, tag, changelog, debugging code and version files, and builds the ZIP in its own temp directory, without changing the project, git or GitHub. The README already documented this option, but the script rejected it.
* BUG: Detection - Recognize plugins and themes outside a `wp-content` path by their `Plugin Name` or `Theme Name` header. A plugin in `content/plugins/` was treated as a non-WordPress project, so a release tagged a new version with no header bump, no constant bump and no ZIP.
* TSK: Tests - Add `tests/test-project-detection.sh` and `tests/test-dry-run.sh`, which need no other projects on disk.

## [0.10.4] - 2026-07-02
* BUG: More robust version checking in CHANGELOG compare link.

## [0.10.3] - 2026-04-27
* BUG: Release - Maybe fix BP plugin early exit.

## [0.10.2] - 2026-04-25
* TWK: Release - More formatting of the compare link.

## [0.10.1] - 2026-04-25
* TWK: Release -  Don't output the header from the changelog section, just show "Changelog".

## [0.10.0] - 2026-04-25
* ENH: Release - Add a Github compare link to the release notes.

## [0.9.18] - 2026-04-24
* BUG: Release - Fix sed_inplace.

## [0.9.17] - 2026-04-24
* BUG: Release - Fix silent failure.

## [0.9.16] - 2026-04-24
* BUG: Release - Account for both ...PLUGIN_VERSION and ...THEME_VERSION in the constants check.

## [0.9.15] - 2026-04-24
* BUG: Release - Another early exit fix.

## [0.9.14] - 2026-04-24
* BUG: Release - Fix early exit.

## [0.9.13] - 2026-04-24
* BUG: Tests - Lots of fixes and cleanup.

## [0.9.12] - 2026-04-24
* BUG: Publish - Update package.json name.

## [0.9.11] - 2026-04-24
* BUG: Publish - Use exact workflow from NPM example.

## [0.9.10] - 2026-04-24
* BUG: Publish - Maybe try unsetting the token.

## [0.9.9] - 2026-04-24
* BUG: Publish - Update package.json.

## [0.9.8] - 2026-04-23
* BUG: Publish - One more time tonight X2.

## [0.9.7] - 2026-04-23
* BUG: Publish - One more time tonight.

## [0.9.6] - 2026-04-23
* BUG: Publish - Kill me.

## [0.9.5] - 2026-04-23
* BUG: Publish - Try again.

## [0.9.5] - 2026-04-23
* BUG: Publish - Another fix.

## [0.9.4] - 2026-04-23
* BUG: Publish - Add back token.

## [0.9.3] - 2026-04-23
* BUG: Publish - Use OIDC.

## [0.9.2] - 2026-04-23
* BUG: Exclude .git dir when checking for Ray debugging.

## [0.9.1] - 2025-10-24
* TWK: Remove exceptions for the Max Marine warehouse operations plugin filename.

## [0.9.0] - 2025-10-03
* ENH: Add a zip script.

## [0.8.22] - 2025-09-18
* BUG: Exclude top-level src directory from block plugin release assets.

## [0.8.21] - 2025-09-18
* BUG: Example fix description.

## [0.8.20] - 2025-09-18
* BUG: Fix sandbox tests...again.

## [0.8.19] - 2025-09-18
* BUG: Fix sandbox tests.

## [0.8.18] - 2025-09-18
* BUG: Conduct the pre-release checks in a temporary sandbox.

## [0.8.17] - 2025-09-18
* BUG: Maybe fix package.json deletion.

## [0.8.16] - 2025-09-18
* BUG: Include composer.json in the block theme build because it uses Laravel.

## [0.8.15] - 2025-09-17
* BUG: Correct src dir exclusion.

## [0.8.14] - 2025-09-17
* BUG: Exclude block src directories from release assets.

## [0.8.13] - 2025-09-17
* BUG: Remove all debugging. I'm potato.

## [0.8.12] - 2025-09-17
* BUG: Fix wp_post_create_release not being called in all success scenarios.

## [0.8.11] - 2025-09-16
* BUG: I hate life.

## [0.8.10] - 2025-09-16
* BUG: Maybe fix again.

## [0.8.9] - 2025-09-16
* BUG: Try to fix release asset upload.

## [0.8.8] - 2025-09-16
* BUG: Simplify release asset upload validation.

## [0.8.7] - 2025-09-16
* BUG: Fix release asset upload validation.

## [0.8.6] - 2025-09-16
* BUG: Add some debugging to the release asset upload.

## [0.8.5] - 2025-09-16
* BUG: Wait for the Zip file to be available before uploading to GitHub.

## [0.8.4] - 2025-09-16
* BUG: Trying another fix for theme builds with vite.

## [0.8.3] - 2025-09-16
* BUG: Maybe fix the theme release asset build.

## [0.8.2] - 2025-09-16
* TWK: Only check for release.yml.

## [0.8.1] - 2025-09-16
* BUG: Fix get_version_package_json function.

## [0.8.0] - 2025-09-16
* ENH: Add more tests.
* ENH: Abstract some more.

## [0.7.7] - 2025-09-15
* BUG: Fix MMWOP release asset detection.

## [0.7.6] - 2025-09-15
* BUG: Only omit step_done if no build script.
* BUG: More formatting during pre-release checks.

## [0.7.5] - 2025-09-15
* TWK: Format output during pre-release checks a bit nicer.

## [0.7.4] - 2025-09-15
* TSK: Bump release to resolve npmcr error.

## [0.7.3] - 2025-09-15
* BUG: Fix a local error.

## [0.7.2] - 2025-09-15
* BUG: Add pre-release check for missing dependencies that might cause errors during the production build.

## [0.7.1] - 2025-09-14
* ENH: Add early exclusion reading to wp_create_release.

## [0.7.0] - 2025-09-14
* ENH: Add custom ZIP exclusions support.

## [0.6.20] - 2025-09-14
* BUG: Exclude action-scheduler and libraries from debugging code check.

## [0.6.19] - 2025-09-14
* ENH: Add more output to the version bump.
* BUG: Maybe fix postinstall.

## [0.6.18] - 2025-09-14
* BUG: Remove extra output during next version replacement.

## [0.6.17] - 2025-09-14
* BUG: Revert back to the inline implementation.

## [0.6.16] - 2025-09-14
* BUG: Fix dependencies.

## [0.6.15] - 2025-09-14
* BUG: Fix package_version_bump_interactive.

## [0.6.14] - 2025-09-14
* BUG: Use package_version_bump_interactive instead of inline implementation in git_create_release.

## [0.6.13] - 2025-09-14
* BUG: Fix zips not being created due to composer dependency conflicts.

## [0.6.12] - 2025-09-14
* BUG: Fix emoji rendering in yarn.

## [0.6.11] - 2025-09-13
* BUG: Only replace the version string in the WP plugin file, not other @since references.

## [0.6.10] - 2025-09-13
* BUG: Exclude /src in block plugin release assets.
* BUG: Make wp_is_block_plugin more robust.

## [0.6.9] - 2025-09-13
* BUG: Fix changelog next version template included in release assets.

## [0.6.8] - 2025-09-13
* BUG: Fix double changelog updates.

## [0.6.7] - 2025-09-13
* BUG: Don't add the NEXT_VERSION template until after the release asset is built.

## [0.6.6.2] - 2025-09-13
* BUG: Example fix description.

## [0.6.6.1] - 2025-09-13
* BUG: Example fix description.

## [0.6.6] - 2025-09-13
* BUG: Fix spacing in version replacement.

## [0.6.5] - 2025-09-13
* BUG: Don't include node_modules in release assets if there are no production dependencies.

## [0.6.4] - 2025-09-13
* BUG: Maybe fix copy_folder.

## [0.6.3] - 2025-09-13
* BUG: NPM doesn't like hotfix versions.

## [0.6.2.1] - 2025-09-13
* BUG: Make release asset header detection more robust.

## [0.6.2] - 2025-09-13
* BUG: Fix version bump and GitHub release issues with empty version variables.

## [0.6.1] - 2025-09-13
* ENH: Add automatic package.json setup functionality.
* BUG: Fix changelog version replacement bug.

## [0.6.0] - 2025-09-13
* ENH: Add optional flags for --check-tools and --test.
* ENH: Add postinstall.js to automatically configure projects.
* ENH: Add copy_folder fallbacks.

## [0.5.2] - 2025-09-12
* BUG: Fix PROJECT_ROOT detection when in a WP plugin or theme.

## [0.5.1] - 2025-09-12
* BUG: Bring everything in line with bash.

## [0.5.0] - 2025-09-12
* BUG: Fix some bugs.  Ready for more testing in a plugin.

## [0.4.2.1] - 2025-09-12
* BUG: Fix version bump and GitHub release issues with empty version variables.

## [0.4.2] - 2025-09-12
* BUG: Fix version bump and GitHub release issues with empty version variables.

## [0.4.1] - 2025-09-12
* ENH: More changes from bash.

## [0.4.0] - 2025-09-12
* ENH: Import latest updates from bash_includes.

## [0.3.0] - 2025-09-10
* ENH: Try interactive_menu_select function.

## [0.2.8] - 2025-09-10
* BUG: Only validate the changelog formatting before the version bump, don't update the version yet.

## [0.2.7] - 2025-09-10
* BUG: FIx .sh files exclusion.

## [0.2.6] - 2025-09-10
* BUG: Fix placeholders.
* BUG: Add constants file support.

## [0.2.5] - 2025-09-10
* BUG: Don't replace version in .sh files.

## [0.2.4] - 2025-09-10
* BUG: Use interactive version bumping.
* BUG: Handle both old format of NEXT_VERSION replacement.

## [0.2.3] - 2025-09-09
* BUG: Go up one more level.

## [0.2.2] - 2025-09-09
* BUG: Distinguish between the script root and the project root.
* BUG: cd to the project root before running the script.

## [0.2.1] - 2025-09-09
* Bump version.

## [0.2.0] - 2025-09-09
* Bump version.

## [0.1.1] - 2025-09-08
* More abstraction.

## [0.1.0] - 2025-09-08
* Initial release.