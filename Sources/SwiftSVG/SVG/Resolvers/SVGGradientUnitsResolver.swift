//
//  Created by Kurlovich Vitali on 9/5/26.
//

public struct SVGGradientUnitsResolver {
    public init() {}

    public func units(from string: some StringProtocol) -> GradientUnits {
        switch string {
        case "userSpaceOnUse":
            .userSpaceOnUse
        case "objectBoundingBox":
            .objectBoundingBox
        default:
            .objectBoundingBox
        }
    }
}
