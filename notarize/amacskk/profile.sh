# shellcheck shell=bash disable=SC2034
# Who may ask for amacSKK (gw31415/amacSKK, a fork of mtgto/macSKK) to be signed.
repo=gw31415/amacSKK
workflow=.github/workflows/release.yml
events='^workflow_dispatch$'
refs='^main$'
# What to sign: the XPC services inside the bundle, before the bundle itself.
# Each gets <name>.entitlements from here; the bundle gets amacSKK.app.entitlements.
bundle=amacSKK.app
inner=(Contents/XPCServices/FetchUpdateService.xpc Contents/XPCServices/SKKServClient.xpc)
