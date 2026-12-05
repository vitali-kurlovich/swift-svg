//
//  Created by Kurlovich Vitali on 9/4/26.
//

public enum GradientUnits {
    case userSpaceOnUse
    case objectBoundingBox
}

public extension GradientUnits {
    static var `default`: Self {
        .objectBoundingBox
    }
}
