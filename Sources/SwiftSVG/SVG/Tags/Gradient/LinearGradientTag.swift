//
//  Created by Kurlovich Vitali on 9/4/26.
//

public struct LinearGradientTag: SVGMutableElement {
    @inlinable
    public static var name: String {
        "linearGradient"
    }

    public var attributes: [String: String] = [:]
    public var childs: [any SVGElement] = []

    init(attributes: [String: String] = [:], childs: [any SVGElement] = []) {
        self.attributes = attributes
        self.childs = childs
    }
}

public extension LinearGradientTag {
    var x1: LengthUnit {
        parseValue(key: "x1")
    }

    var y1: LengthUnit {
        parseValue(key: "y1")
    }

    var x2: LengthUnit {
        parseValue(key: "x2", default: .percent(100))
    }

    var y2: LengthUnit {
        parseValue(key: "y2")
    }

    var gradientUnits: GradientUnits {
        SVGGradientUnitsResolver().units(from: attributes["gradientUnits"] ?? "")
    }

    var spreadMethod: SpreadMethod {
        SVGSpreadMethodResolver().method(from: attributes["spreadMethod"] ?? "")
    }
}

private extension LinearGradientTag {
    func parseValue(key: String, default value: LengthUnit = .percent(0)) -> LengthUnit {
        guard let string = attributes[key] else {
            return value
        }

        return SVGLengthUnitResolver().unit(from: string) ?? value
    }
}
