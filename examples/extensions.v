module main

import vx11
import vx11.xinerama
import vx11.shape
import vx11.screensaver
import vx11.randr

fn main() {
	mut display := vx11.connect('')!
	defer { display.close() }
	if xinerama.available(display)! {
		monitors := xinerama.bind(display)!
		println('Xinerama ${monitors.major}.${monitors.minor}, active: ${monitors.active()!}')
		for screen in monitors.screens()! {
			println('head ${screen.number}: ${screen.width}x${screen.height} at ${screen.x},${screen.y}')
		}
	} else {
		println('Xinerama is unavailable')
	}
	if screensaver.available(display)! {
		saver := screensaver.bind(display)!
		println('Idle for ${saver.idle_ms()!} ms')
	} else {
		println('Screen saver extension is unavailable')
	}
	if shape.available(display)! {
		shapes := shape.bind(display)!
		println('SHAPE ${shapes.major}.${shapes.minor}')
	} else {
		println('SHAPE is unavailable')
	}
	if randr.available(display)! {
		outputs := randr.bind(display)!
		println('RandR ${outputs.major}.${outputs.minor}')
		if outputs.supports(1, 2) {
			root := display.root()!
			resources := outputs.resources(root)!
			for output in resources.outputs {
				if !output.connected() {
					println('output ${output.name}: disconnected')
					continue
				}
				crtc := resources.crtc(output.crtc) or {
					println('output ${output.name}: connected, off')
					continue
				}
				mode := resources.mode(crtc.mode) or { continue }
				println('output ${output.name}: ${mode.width}x${mode.height} @ ${mode.refresh_rate():.2f} Hz at ${crtc.x},${crtc.y}')
			}
			if outputs.supports(1, 5) {
				for monitor in outputs.monitors(root, true)! {
					println('monitor ${display.atom_name(monitor.name)!}: ${monitor.width}x${monitor.height} at ${monitor.x},${monitor.y}${if monitor.primary { ' (primary)' } else { '' }}')
				}
			}
		}
	} else {
		println('RandR is unavailable')
	}
}
