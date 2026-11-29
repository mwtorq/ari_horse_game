import SceneKit
import UIKit

/// Soft HT trail-camp accents at meadow/forest — tents, bedrolls, cookfire ring, lanterns, hitch.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCampLook3D {

    static func applyAll(on root: SCNNode) {
        addCanvasTents(on: root)
        addBedrolls(on: root)
        addCookfireRing(on: root)
        addCampLanterns(on: root)
        addHitchLine(on: root)
        addSupplyCrates(on: root)
        addWashBasin(on: root)
        addTrailMapBoard(on: root)
        polishCampMaterials(on: root)
    }

    // MARK: - Tents

    /// Soft canvas A-frame tents.
    private static func addCanvasTents(on root: SCNNode) {
        if root.childNode(withName: "htCampTents", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCampTents"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let tent = GeometryKit3D.canvasTent()
            tent.position = SCNVector3(p.x + 12.0 + Float(i) * 4.5, 0, p.z - 8.0)
            tent.eulerAngles.y = Float(i) * 0.3
            group.addChildNode(tent)
        }
        root.addChildNode(group)
    }

    // MARK: - Bedrolls

    /// Soft bedrolls beside tents.
    private static func addBedrolls(on root: SCNNode) {
        if root.childNode(withName: "htCampBedrolls", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCampBedrolls"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let roll = GeometryKit3D.bedroll()
            roll.position = SCNVector3(p.x + 13.0 + Float(i) * 1.2, 0.08, p.z - 6.5)
            group.addChildNode(roll)
        }
        root.addChildNode(group)
    }

    // MARK: - Cookfire

    /// Soft cookfire ring (reuses campfire + stone ring).
    private static func addCookfireRing(on root: SCNNode) {
        if root.childNode(withName: "htCookfireRing", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCookfireRing"
        let p = WorldCoords3D.place(.wildMeadow)
        let fire = GeometryKit3D.campfire()
        fire.position = SCNVector3(p.x + 14.5, 0, p.z - 9.5)
        group.addChildNode(fire)
        for i in 0..<6 {
            let a = Float(i) / 6 * .pi * 2
            let rock = GeometryKit3D.chunkyRock(radius: 0.18)
            rock.position = SCNVector3(p.x + 14.5 + cos(a) * 0.7, 0, p.z - 9.5 + sin(a) * 0.7)
            group.addChildNode(rock)
        }
        root.addChildNode(group)
    }

    // MARK: - Lanterns

    /// Soft camp lanterns on posts.
    private static func addCampLanterns(on root: SCNNode) {
        if root.childNode(withName: "htCampLanterns", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCampLanterns"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let lantern = GeometryKit3D.ranchLantern()
            lantern.position = SCNVector3(p.x + 11.5 + Float(i) * 2.5, 1.2, p.z - 7.0)
            group.addChildNode(lantern)
        }
        root.addChildNode(group)
    }

    // MARK: - Hitch line

    /// Soft camp hitch line for trail horses.
    private static func addHitchLine(on root: SCNNode) {
        if root.childNode(withName: "htCampHitch", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCampHitch"
        let p = WorldCoords3D.place(.wildMeadow)
        let hitch = GeometryKit3D.hitchRail(width: 4.0)
        hitch.position = SCNVector3(p.x + 10.0, 0, p.z - 10.5)
        group.addChildNode(hitch)
        root.addChildNode(group)
    }

    // MARK: - Supply crates

    /// Soft supply crates at camp edge.
    private static func addSupplyCrates(on root: SCNNode) {
        if root.childNode(withName: "htCampCrates", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCampCrates"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let crate = GeometryKit3D.fruitCrate()
            crate.position = SCNVector3(p.x + 16.0, Float(i % 2) * 0.4, p.z - 8.0 + Float(i / 2) * 0.9)
            group.addChildNode(crate)
        }
        let sack = GeometryKit3D.feedSack()
        sack.position = SCNVector3(p.x + 16.5, 0, p.z - 7.0)
        group.addChildNode(sack)
        root.addChildNode(group)
    }

    // MARK: - Wash basin

    /// Soft camp wash basin.
    private static func addWashBasin(on root: SCNNode) {
        if root.childNode(withName: "htCampBasin", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCampBasin"
        let p = WorldCoords3D.place(.wildMeadow)
        let basin = GeometryKit3D.campWashBasin()
        basin.position = SCNVector3(p.x + 12.5, 0, p.z - 11.0)
        group.addChildNode(basin)
        root.addChildNode(group)
    }

    // MARK: - Trail map

    /// Soft trail-map board at camp entrance.
    private static func addTrailMapBoard(on root: SCNNode) {
        if root.childNode(withName: "htCampMap", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCampMap"
        let p = WorldCoords3D.place(.wildMeadow)
        let board = GeometryKit3D.trailMapBoard()
        board.position = SCNVector3(p.x + 9.0, 1.4, p.z - 6.0)
        group.addChildNode(board)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft canvas + dry wood — ranch neutrals, warm fire only.
    private static func polishCampMaterials(on root: SCNNode) {
        let names = [
            "htCampTents", "htCampBedrolls", "htCookfireRing", "htCampLanterns",
            "htCampHitch", "htCampCrates", "htCampBasin", "htCampMap",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("canvas") || n.contains("bedroll") || n.contains("fabric") {
                        mat.roughness.contents = NSNumber(value: 0.88)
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
