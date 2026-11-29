import SceneKit
import UIKit

/// Soft HT windmill accents near pasture — tower, sails, gear house, millstone, grain sacks.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWindmillLook3D {

    static func applyAll(on root: SCNNode) {
        addMillTower(on: root)
        addSailCross(on: root)
        addGearHouse(on: root)
        addMillstone(on: root)
        addGrainSacks(on: root)
        addTailVane(on: root)
        addAccessStairs(on: root)
        addMillPondCue(on: root)
        polishWindmillMaterials(on: root)
    }

    // MARK: - Tower

    /// Soft windmill tower.
    private static func addMillTower(on root: SCNNode) {
        if root.childNode(withName: "htMillTower", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMillTower"
        let p = WorldCoords3D.place(.pasture)
        let tower = GeometryKit3D.windmillTower()
        tower.position = SCNVector3(p.x + 14.0, 0, p.z - 10.0)
        group.addChildNode(tower)
        root.addChildNode(group)
    }

    // MARK: - Sails

    /// Soft sail cross.
    private static func addSailCross(on root: SCNNode) {
        if root.childNode(withName: "htMillSails", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMillSails"
        let p = WorldCoords3D.place(.pasture)
        let sails = GeometryKit3D.windmillSails()
        sails.position = SCNVector3(p.x + 14.0, 5.5, p.z - 8.8)
        group.addChildNode(sails)
        root.addChildNode(group)
    }

    // MARK: - Gear house

    /// Soft gear-house annex.
    private static func addGearHouse(on root: SCNNode) {
        if root.childNode(withName: "htGearHouse", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGearHouse"
        let p = WorldCoords3D.place(.pasture)
        let house = GeometryKit3D.millGearHouse()
        house.position = SCNVector3(p.x + 12.0, 0, p.z - 10.0)
        group.addChildNode(house)
        root.addChildNode(group)
    }

    // MARK: - Millstone

    /// Soft millstone display.
    private static func addMillstone(on root: SCNNode) {
        if root.childNode(withName: "htMillstone", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMillstone"
        let p = WorldCoords3D.place(.pasture)
        let stone = GeometryKit3D.millstone()
        stone.position = SCNVector3(p.x + 11.0, 0, p.z - 8.5)
        group.addChildNode(stone)
        root.addChildNode(group)
    }

    // MARK: - Grain sacks

    /// Soft grain sacks at mill door.
    private static func addGrainSacks(on root: SCNNode) {
        if root.childNode(withName: "htMillSacks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMillSacks"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let sack = GeometryKit3D.feedSack()
            sack.position = SCNVector3(p.x + 12.5 + Float(i % 2) * 0.5, Float(i / 2) * 0.35, p.z - 8.0)
            group.addChildNode(sack)
        }
        root.addChildNode(group)
    }

    // MARK: - Tail vane

    /// Soft tail vane.
    private static func addTailVane(on root: SCNNode) {
        if root.childNode(withName: "htMillVane", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMillVane"
        let p = WorldCoords3D.place(.pasture)
        let vane = GeometryKit3D.millTailVane()
        vane.position = SCNVector3(p.x + 14.0, 5.8, p.z - 11.2)
        group.addChildNode(vane)
        root.addChildNode(group)
    }

    // MARK: - Stairs

    /// Soft access stairs.
    private static func addAccessStairs(on root: SCNNode) {
        if root.childNode(withName: "htMillStairs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMillStairs"
        let p = WorldCoords3D.place(.pasture)
        let stairs = GeometryKit3D.mountingBlock()
        stairs.scale = SCNVector3(1.2, 1.0, 1.0)
        stairs.position = SCNVector3(p.x + 12.8, 0, p.z - 11.5)
        group.addChildNode(stairs)
        root.addChildNode(group)
    }

    // MARK: - Mill pond cue

    /// Soft wet-sand mill-pond rim cue.
    private static func addMillPondCue(on root: SCNNode) {
        if root.childNode(withName: "htMillPond", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMillPond"
        let p = WorldCoords3D.place(.pasture)
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 2.0, pipeRadius: 0.15))
        rim.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.5, green: 0.45, blue: 0.35, alpha: 1),
            roughness: 0.92,
            map: TextureFactory3D.wetSand
        )
        rim.position = SCNVector3(p.x + 16.5, 0.05, p.z - 10.0)
        rim.castsShadow = false
        rim.name = "htMillPondRim"
        group.addChildNode(rim)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft wood sails + painted tower — bright HT midday.
    private static func polishWindmillMaterials(on root: SCNNode) {
        let names = [
            "htMillTower", "htMillSails", "htGearHouse", "htMillstone",
            "htMillSacks", "htMillVane", "htMillStairs", "htMillPond",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("sail") || n.contains("canvas") {
                        mat.roughness.contents = NSNumber(value: 0.88)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else if n.contains("stone") || n.contains("millstone") {
                        mat.roughness.contents = NSNumber(value: 0.95)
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
