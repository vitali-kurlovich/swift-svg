//
//  Created by Kurlovich Vitali on 9/5/26.
//

public struct SVGSpreadMethodResolver {
    public init() {}

    public func method(from string: some StringProtocol) -> SpreadMethod {
        switch string {
        case "pad":
            .pad
        case "reflect":
            .reflect
        case "repeat":
            .repeat
        default:
            .pad
        }
    }
}
