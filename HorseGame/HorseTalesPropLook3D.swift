import SceneKit
import UIKit

/// Soft HT ranch prop accents — buckets, lanterns, wheelbarrow, feed sacks, brush rack.
/// Sibling post-build only; does not rewrite densify prop meshes in RanchSCNWorld.
enum HorseTalesPropLook3D {

    static func applyAll(on root: SCNNode) {
        addBarnBucketRow(on: root)
        addPorchLanterns(on: root)
        addPastureWheelbarrow(on: root)
        addFeedSackStack(on: root)
        addWashBrushRack(on: root)
        addSaddleStandAccent(on: root)
        addLawnPicnicBench(on: root)
        addTrailMileMarker(on: root)
        polishPropMaterials(on: root)
    }

    // MARK: - Barn buckets

    /// Soft water/feed buckets by barn door — ranch neutrals, contained vessels.
    private static func addBarnBucketRow(on root: SCNNode) {
        if root.childNode(withName: "htBarnBuckets", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarnBuckets"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let bucket = GeometryKit3D.ranchBucket(
                color: i % 2 == 0
                    ? UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 1)
                    : UIColor(red: 0.35, green: 0.45, blue: 0.38, alpha: 1)
            )
            bucket.position = SCNVector3(p.x - 3.2 + Float(i) * 0.55, 0, p.z + 3.6)
            group.addChildNode(bucket)
        }
        root.addChildNode(group)
    }

    // MARK: - Porch lanterns

    /// Soft warm lanterns on house porch posts — HT golden hour cue.
    private static func addPorchLanterns(on root: SCNNode) {
        if root.childNode(withName: "htPorchLanterns", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPorchLanterns"
        let p = WorldCoords3D.place(.house)
        for x in [-1.55, 1.55] as [Float] {
            let lantern = GeometryKit3D.ranchLantern()
            lantern.position = SCNVector3(p.x + x, 2.0, p.z + 2.45)
            group.addChildNode(lantern)
        }
        root.addChildNode(group)
    }

    // MARK: - Wheelbarrow

    /// Soft wheelbarrow near pasture — chunky charming, not kit blocky.
    private static func addPastureWheelbarrow(on root: SCNNode) {
        if root.childNode(withName: "htWheelbarrow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelbarrow"
        let p = WorldCoords3D.place(.pasture)
        let barrow = GeometryKit3D.wheelbarrow()
        barrow.position = SCNVector3(p.x + 5.5, 0, p.z - 2.0)
        barrow.eulerAngles.y = 0.6
        group.addChildNode(barrow)
        root.addChildNode(group)
    }

    // MARK: - Feed sacks

    /// Soft feed sack stack near barn loft approach.
    private static func addFeedSackStack(on root: SCNNode) {
        if root.childNode(withName: "htFeedSacks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFeedSacks"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<6 {
            let sack = GeometryKit3D.feedSack()
            sack.position = SCNVector3(
                p.x + 3.8 + Float(i % 2) * 0.55,
                0.2 + Float(i / 2) * 0.35,
                p.z - 2.5 + Float(i % 3) * 0.4
            )
            sack.eulerAngles.y = Float(i) * 0.25
            group.addChildNode(sack)
        }
        root.addChildNode(group)
    }

    // MARK: - Wash brush rack

    /// Soft brush/comb rack at wash rack — tack care props.
    private static func addWashBrushRack(on root: SCNNode) {
        if root.childNode(withName: "htBrushRack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBrushRack"
        let p = WorldCoords3D.place(.washRack)
        let rack = GeometryKit3D.brushRack()
        rack.position = SCNVector3(p.x + 2.2, 0, p.z - 1.0)
        group.addChildNode(rack)
        root.addChildNode(group)
    }

    // MARK: - Saddle stand

    /// Soft empty saddle stand near Gary’s tack — display prop.
    private static func addSaddleStandAccent(on root: SCNNode) {
        if root.childNode(withName: "htSaddleStand", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSaddleStand"
        let p = WorldCoords3D.place(.garyTack)
        let stand = GeometryKit3D.saddleStand()
        stand.position = SCNVector3(p.x - 1.8, 0, p.z + 1.2)
        group.addChildNode(stand)
        root.addChildNode(group)
    }

    // MARK: - Lawn bench

    /// Soft picnic bench on lawn — wood end-grain read.
    private static func addLawnPicnicBench(on root: SCNNode) {
        if root.childNode(withName: "htLawnBench", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLawnBench"
        let p = WorldCoords3D.place(.lawn)
        let bench = GeometryKit3D.picnicBench()
        bench.position = SCNVector3(p.x + 2.0, 0, p.z + 1.5)
        bench.eulerAngles.y = -0.3
        group.addChildNode(bench)
        root.addChildNode(group)
    }

    // MARK: - Trail mile marker

    /// Soft wooden mile/path marker on house→barn trail.
    private static func addTrailMileMarker(on root: SCNNode) {
        if root.childNode(withName: "htTrailMarkers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrailMarkers"
        let a = WorldCoords3D.place(.house)
        let b = WorldCoords3D.place(.barn)
        for (i, t) in [0.25, 0.5, 0.75].enumerated() {
            let marker = GeometryKit3D.trailMarker(labelIndex: i)
            marker.position = SCNVector3(
                a.x + (b.x - a.x) * Float(t) + 1.4,
                0,
                a.z + (b.z - a.z) * Float(t)
            )
            group.addChildNode(marker)
        }
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft prop materials — dry wood, matte metal rims, no plastic toy shine.
    private static func polishPropMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("bucket") || name.contains("lantern") || name.contains("barrow")
                || name.contains("sack") || name.contains("brush") || name.contains("saddle")
                || name.contains("bench") || name.contains("marker") || name.contains("prop") else { return }
            for mat in geo.materials {
                mat.lightingModel = .physicallyBased
                if name.contains("metal") || name.contains("rim") || name.contains("lantern") {
                    mat.roughness.contents = NSNumber(value: 0.48)
                    mat.metalness.contents = NSNumber(value: 0.35)
                } else if name.contains("sack") || name.contains("fabric") {
                    mat.roughness.contents = NSNumber(value: 0.92)
                    mat.metalness.contents = NSNumber(value: 0.0)
                } else {
                    mat.roughness.contents = NSNumber(value: 0.8)
                    mat.metalness.contents = NSNumber(value: 0.04)
                }
            }
        }
    }
}
