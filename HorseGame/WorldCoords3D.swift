import Foundation
import SceneKit

/// Maps legacy 2D ranch pixel hubs into immersive SceneKit meters.
enum WorldCoords3D {
    static let scale: Float = 1.0 / 40.0
    static let originX: Float = 1900
    static let originZ: Float = 1100

    static func to3D(_ point: CGPoint) -> SCNVector3 {
        SCNVector3(
            (Float(point.x) - originX) * scale,
            0,
            (Float(point.y) - originZ) * scale
        )
    }

    static func to2D(_ position: SCNVector3) -> CGPoint {
        CGPoint(
            x: CGFloat(position.x / scale + originX),
            y: CGFloat(position.z / scale + originZ)
        )
    }

    static func place(_ place: WorldPlace) -> SCNVector3 {
        to3D(place.point)
    }

    static var worldBounds: (minX: Float, maxX: Float, minZ: Float, maxZ: Float) {
        let w = Float(RanchWorld.worldSize.width)
        let h = Float(RanchWorld.worldSize.height)
        return (
            (0 - originX) * scale,
            (w - originX) * scale,
            (0 - originZ) * scale,
            (h - originZ) * scale
        )
    }
}

extension Gait {
    /// Ground speed in meters/sec for SceneKit free-roam.
    var speedMeters: Float {
        Float(speed) * WorldCoords3D.scale
    }
}
