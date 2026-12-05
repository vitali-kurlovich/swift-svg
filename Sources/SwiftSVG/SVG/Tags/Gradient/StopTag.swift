//
//  Created by Kurlovich Vitali on 9/4/26.
//

public struct StopTag: SVGMutableElement {
    @inlinable
    public static var name: String {
        "stop"
    }

    public var attributes: [String: String] = [:]
    public var childs: [any SVGElement] = []

    init(attributes: [String: String] = [:], childs: [any SVGElement] = []) {
        self.attributes = attributes
        self.childs = childs
    }
}
