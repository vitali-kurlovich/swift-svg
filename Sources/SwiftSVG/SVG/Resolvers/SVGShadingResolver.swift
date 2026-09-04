//
//  Created by Kurlovich Vitali on 9/4/26.
//

public struct SVGShadingResolver {
    public init() {}

    public func resolve(from string: some StringProtocol) -> Shading? {
        if string.hasPrefix("url(") {
            return .url(String(string.dropFirst("url(".count).dropLast()))
        }

        let resolver = SVGColorResolver()

        if let color = resolver.color(from: string) {
            return .color(color)
        }

        return nil
    }
}
