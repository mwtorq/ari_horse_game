import SceneKit
import UIKit

/// Soft HT pasture accents — salt lick, shade shelter, mineral feeder, grazing markers.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPastureLook3D {

    static func applyAll(on root: SCNNode) {
        addSaltLick(on: root)
        addShadeShelter(on: root)
        addMineralFeeder(on: root)
        addGrazingMarkers(on: root)
        addSpareTrough(on: root)
        addManureRakeStand(on: root)
        addHitchPosts(on: root)
        addFlySheetRail(on: root)
        polishPastureMaterials(on: root)
    }

    // MARK: - Salt lick

    /// Soft mineral salt block on a low stand.
    private static func addSaltLick(on root: SCNNode) {
        if root.childNode(withName: "htSaltLick", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSaltLick"
        let p = WorldCoords3D.place(.pasture)
        let lick = GeometryKit3D.saltLick()
        lick.position = SCNVector3(p.x + 4.5, 0, p.z - 3.0)
        group.addChildNode(lick)
        root.addChildNode(group)
    }

    // MARK: - Shade shelter

    /// Soft three-sided run-in shade shelter.
    private static func addShadeShelter(on root: SCNNode) {
        if root.childNode(withName: "htShadeShelter", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htShadeShelter"
        let p = WorldCoords3D.place(.pasture)
        let shelter = GeometryKit3D.shadeShelter()
        shelter.position = SCNVector3(p.x - 6.0, 0, p.z + 5.0)
        group.addChildNode(shelter)
        root.addChildNode(group)
    }

    // MARK: - Mineral feeder

    /// Soft covered mineral / grain feeder.
    private static func addMineralFeeder(on root: SCNNode) {
        if root.childNode(withName: "htMineralFeeder", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMineralFeeder"
        let p = WorldCoords3D.place(.pasture)
        let feeder = GeometryKit3D.mineralFeeder()
        feeder.position = SCNVector3(p.x + 2.0, 0, p.z + 4.5)
        group.addChildNode(feeder)
        root.addChildNode(group)
    }

    // MARK: - Grazing markers

    /// Soft painted grazing / rotation markers.
    private static func addGrazingMarkers(on root: SCNNode) {
        if root.childNode(withName: "htGrazingMarkers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGrazingMarkers"
        let p = WorldCoords3D.place(.pasture)
        let offsets: [(Float, Float, Int)] = [
            (8.0, -2.0, 0), (-4.0, 8.0, 1), (10.0, 6.0, 2), (-8.0, -5.0, 3),
        ]
        for (dx, dz, idx) in offsets {
            let marker = GeometryKit3D.grazingMarker(index: idx)
            marker.position = SCNVector3(p.x + dx, 0, p.z + dz)
            group.addChildNode(marker)
        }
        root.addChildNode(group)
    }

    // MARK: - Spare trough

    /// Soft spare pasture water trough.
    private static func addSpareTrough(on root: SCNNode) {
        if root.childNode(withName: "htPastureTrough", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPastureTrough"
        let p = WorldCoords3D.place(.pasture)
        let trough = GeometryKit3D.waterTrough()
        trough.position = SCNVector3(p.x - 2.5, 0, p.z - 5.5)
        group.addChildNode(trough)
        root.addChildNode(group)
    }

    // MARK: - Manure rake

    /// Soft manure rake leaning on a post.
    private static func addManureRakeStand(on root: SCNNode) {
        if root.childNode(withName: "htManureRake", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htManureRake"
        let p = WorldCoords3D.place(.pasture)
        let rake = GeometryKit3D.manureRake()
        rake.position = SCNVector3(p.x + 6.5, 0, p.z + 1.0)
        group.addChildNode(rake)
        root.addChildNode(group)
    }

    // MARK: - Hitch posts

    /// Soft hitch posts along pasture fence line.
    private static func addHitchPosts(on root: SCNNode) {
        if root.childNode(withName: "htPastureHitch", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPastureHitch"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let hitch = GeometryKit3D.hitchRail(width: 1.6)
            hitch.position = SCNVector3(p.x - 10.0 + Float(i) * 2.2, 0, p.z - 1.5)
            group.addChildNode(hitch)
        }
        root.addChildNode(group)
    }

    // MARK: - Fly-sheet rail

    /// Soft fly-sheet / blanket drying rail.
    private static func addFlySheetRail(on root: SCNNode) {
        if root.childNode(withName: "htFlySheetRail", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFlySheetRail"
        let p = WorldCoords3D.place(.pasture)
        let rail = GeometryKit3D.flySheetRail()
        rail.position = SCNVector3(p.x + 1.0, 0, p.z - 7.0)
        group.addChildNode(rail)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft dry wood + matte metal — ranch neutrals, no chrome.
    private static func polishPastureMaterials(on root: SCNNode) {
        let names = [
            "htSaltLick", "htShadeShelter", "htMineralFeeder", "htGrazingMarkers",
            "htPastureTrough", "htManureRake", "htPastureHitch", "htFlySheetRail",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("salt") || n.contains("mineral") {
                        mat.roughness.contents = NSNumber(value: 0.95)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else if n.contains("sheet") || n.contains("fabric") {
                        mat.roughness.contents = NSNumber(value: 0.8)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
