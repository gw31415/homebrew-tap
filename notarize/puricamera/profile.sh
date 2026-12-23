# shellcheck shell=bash disable=SC2034
repo=gw31415/PuriCamera
workflow=.github/workflows/macos.yml
events='^(push|workflow_dispatch)$'
refs='^(main|v(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*))$'
bundle=PuriCamera.app
inner=(Contents/Library/SystemExtensions/dev.amas.PuriCamera.macOS.Camera.systemextension)
