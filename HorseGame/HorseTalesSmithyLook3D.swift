import SceneKit
import UIKit

/// Soft HT smithy accents near Mark’s — bellows, quench tub, tongs rack, bar stock, chimney glow.
/// Sibling post-build only; complements FarrierLook without densify ownership.
enum HorseTalesSmithyLook3D {

    static func applyAll(on root: SCNNode) {
        addBellows(on: root)
        addQuenchTub(on: root)
        addTongsRack(on: root)
        addBarStock(on: root)
        addChimneyGlow(on: root)
        addWorkBench(on: root)
        addSlagBucket(on: root)
        addSafetyApron(on: root)
        polishSmithyMaterials(on: root)
    }

    // MARK: - Bellows

    /// Soft forge bellows.
    private static func addBellows(on root: SCNNode) {
        if root.childNode(withName: "htSmithyBellows", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSmithyBellows"
        let p = WorldCoords3D.place(.markEquipment)
        let bellows = GeometryKit3D.forgeBellows()
        bellows.position = SCNVector3(p.x - 4.5, 0, p.z - 3.0)
        group.addChildNode(bellows)
        root.addChildNode(group)
    }

    // MARK: - Quench tub

    /// Soft quench water tub.
    private static func addQuenchTub(on root: SCNNode) {
        if root.childNode(withName: "htQuenchTub", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htQuenchTub"
        let p = WorldCoords3D.place(.markEquipment)
        let tub = GeometryKit3D.quenchTub()
        tub.position = SCNVector3(p.x - 5.5, 0, p.z - 1.5)
        group.addChildNode(tub)
        root.addChildNode(group)
    }

    // MARK: - Tongs

    /// Soft tongs / hammer rack.
    private static func addTongsRack(on root: SCNNode) {
        if root.childNode(withName: "htTongsRack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTongsRack"
        let p = WorldCoords3D.place(.markEquipment)
        let rack = GeometryKit3D.tongsRack()
        rack.position = SCNVector3(p.x - 3.5, 0, p.z - 3.5)
        group.addChildNode(rack)
        root.addChildNode(group)
    }

    // MARK: - Bar stock

    /// Soft bar-stock rack.
    private static func addBarStock(on root: SCNNode) {
        if root.childNode(withName: "htBarStock", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarStock"
        let p = WorldCoords3D.place(.markEquipment)
        let stock = GeometryKit3D.barStockRack()
        stock.position = SCNVector3(p.x - 6.0, 0, p.z - 2.5)
        group.addChildNode(stock)
        root.addChildNode(group)
    }

    // MARK: - Chimney glow

    /// Soft smithy chimney with warm glow.
    private static func addChimneyGlow(on root: SCNNode) {
        if root.childNode(withName: "htSmithyChimney", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSmithyChimney"
        let p = WorldCoords3D.place(.markEquipment)
        let chimney = GeometryKit3D.smithyChimney()
        chimney.position = SCNVector3(p.x - 5.0, 0, p.z - 4.0)
        group.addChildNode(chimney)
        root.addChildNode(group)
    }

    // MARK: - Workbench

    /// Soft smithy workbench.
    private static func addWorkBench(on root: SCNNode) {
        if root.childNode(withName: "htSmithyBench", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSmithyBench"
        let p = WorldCoords3D.place(.markEquipment)
        let bench = GeometryKit3D.pottingBench()
        bench.position = SCNVector3(p.x - 2.5, 0, p.z - 2.0)
        group.addChildNode(bench)
        root.addChildNode(group)
    }

    // MARK: - Slag bucket

    /// Soft slag / ash bucket.
    private static func addSlagBucket(on root: SCNNode) {
        if root.childNode(withName: "htSlagBucket", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSlagBucket"
        let p = WorldCoords3D.place(.markEquipment)
        let bucket = GeometryKit3D.ranchBucket(
            color: UIColor(red: 0.3, green: 0.3, blue: 0.32, alpha: 1)
        )
        bucket.position = SCNVector3(p.x - 4.0, 0, p.z - 1.0)
        group.addChildNode(bucket)
        root.addChildNode(group)
    }

    // MARK: - Apron

    /// Soft leather smithy apron.
    private static func addSafetyApron(on root: SCNNode) {
        if root.childNode(withName: "htSmithyApron", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSmithyApron"
        let p = WorldCoords3D.place(.markEquipment)
        let apron = GeometryKit3D.leatherApron()
        apron.position = SCNVector3(p.x - 3.0, 1.5, p.z - 3.8)
        group.addChildNode(apron)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft satin metal + dry leather — warm forge only, no harsh black.
    private static func polishSmithyMaterials(on root: SCNNode) {
        let names = [
            "htSmithyBellows", "htQuenchTub", "htTongsRack", "htBarStock",
            "htSmithyChimney", "htSmithyBench", "htSlagBucket", "htSmithyApron",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("metal") || n.contains("tong") || n.contains("bar") || n.contains("chimney") {
                        mat.roughness.contents = NSNumber(value: 0.5)
                        mat.metalness.contents = NSNumber(value: 0.5)
                    } else if n.contains("leather") || n.contains("apron") || n.contains("bellows") {
                        mat.roughness.contents = NSNumber(value: 0.82)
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
