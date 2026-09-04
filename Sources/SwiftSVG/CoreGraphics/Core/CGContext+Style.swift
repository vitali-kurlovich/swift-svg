//
//  Created by Kurlovich Vitali on 8/16/26.
//

import class CoreGraphics.CGColor
import class CoreGraphics.CGContext

public extension CGContext {
    func setOpacity(_ opacity: SolidOpacity) {
        setAlpha(.init(opacity.value))
    }
}

public extension CGContext {
    func setFill(_ fill: Fill) {
        setOpacity(fill.opacity)
        setFillShading(fill.shading)
    }

    func setFillShading(_ shading: Shading) {
        switch shading {
        case .none, .url:
            setFillColor(CGColor.clear)
        case let .color(color):
            setFillColor(CGColor.color(from: color))
        }
    }
}

public extension CGContext {
    func setStroke(_ stroke: Stroke) {
        setOpacity(stroke.opacity)
        setStrokeShading(stroke.shading)

        switch stroke.width.value {
        case let .pixel(double):
            setLineWidth(double)
        case let .percent(double):
            break
        }
    }

    func setStrokeShading(_ shading: Shading) {
        switch shading {
        case .none, .url:
            setStrokeColor(CGColor.clear)
        case let .color(color):
            setStrokeColor(CGColor.color(from: color))
        }
    }
}
