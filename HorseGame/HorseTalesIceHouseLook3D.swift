import SceneKit
import UIKit

/// Soft HT ice-house accents near well — cold cellar, ice blocks, tongs, sawdust, ramp, latch.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesIceHouseLook3D {

    static func applyAll(on root: SCNNode) {
        addIceHouseShell(on: root)
        addIceBlocks(on: root)
        addIceTongs(on: root)
        addSawdustBins(on: root)
        addLoadRamp(on: root)
        addHeavyLatch(on: root)
        addDrainChannel(on: root)
        addShadeRoof(on: root)
        polishIceHouseMaterials(on: root)
    }

    // MARK: - Shell

    /// Soft earth-bermed ice-house shell.
    private static func addIceHouseShell(on root: SCNNode) {
        if root.childNode(withName: "htIceHouse", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htIceHouse"
        let p = WorldCoords3D.place(.well)
        let shell = GeometryKit3D.iceHouseShell()
        shell.position = SCNVector3(p.x - 6.0, 0, p.z - 5.0)
        group.addChildNode(shell)
        root.addChildNode(group)
    }

    // MARK: - Ice blocks

    /// Soft stacked ice-block cards.
    private static func addIceBlocks(on root: SCNNode) {
        if root.childNode(withName: "htIceBlocks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htIceBlocks"
        let p = WorldCoords3D.place(.well)
        for i in 0..<6 {
            let block = GeometryKit3D.iceBlock()
            block.position = SCNVector3(
                p.x - 6.5 + Float(i % 3) * 0.55,
                Float(i / 3) * 0.4,
                p.z - 5.2
            )
            group.addChildNode(block)
        }
        root.addChildNode(group)
    }

    // MARK: - Tongs

    /// Soft ice tongs rack.
    private static func addIceTongs(on root: SCNNode) {
        if root.childNode(withName: "htIceTongs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htIceTongs"
        let p = WorldCoords3D.place(.well)
        let tongs = GeometryKit3D.tongsRack()
        tongs.position = SCNVector3(p.x - 4.5, 0, p.z - 5.5)
        group.addChildNode(tongs)
        root.addChildNode(group)
    }

    // MARK: - Sawdust

    /// Soft sawdust insulation bins.
    private static func addSawdustBins(on root: SCNNode) {
        if root.childNode(withName: "htSawdustBins", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSawdustBins"
        let p = WorldCoords3D.place(.well)
        for i in 0..<2 {
            let bin = GeometryKit3D.sawdustBin()
            bin.position = SCNVector3(p.x - 7.5 + Float(i) * 1.5, 0, p.z - 3.8)
            group.addChildNode(bin)
        }
        root.addChildNode(group)
    }

    // MARK: - Ramp

    /// Soft load ramp.
    private static func addLoadRamp(on root: SCNNode) {
        if root.childNode(withName: "htIceRamp", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htIceRamp"
        let p = WorldCoords3D.place(.well)
        let ramp = GeometryKit3D.iceLoadRamp()
        ramp.position = SCNVector3(p.x - 6.0, 0, p.z - 3.2)
        group.addChildNode(ramp)
        root.addChildNode(group)
    }

    // MARK: - Latch

    /// Soft heavy door latch.
    private static func addHeavyLatch(on root: SCNNode) {
        if root.childNode(withName: "htIceLatch", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htIceLatch"
        let p = WorldCoords3D.place(.well)
        let latch = GeometryKit3D.heavyDoorLatch()
        latch.position = SCNVector3(p.x - 5.0, 1.0, p.z - 4.2)
        group.addChildNode(latch)
        root.addChildNode(group)
    }

    // MARK: - Drain

    /// Soft meltwater drain channel.
    private static func addDrainChannel(on root: SCNNode) {
        if root.childNode(withName: "htIceDrain", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htIceDrain"
        let p = WorldCoords3D.place(.well)
        let drain = GeometryKit3D.drainGrate()
        drain.position = SCNVector3(p.x - 6.0, 0.02, p.z - 2.5)
        group.addChildNode(drain)
        root.addChildNode(group)
    }

    // MARK: - Shade roof

    /// Soft shade roof over ice house.
    private static func addShadeRoof(on root: SCNNode) {
        if root.childNode(withName: "htIceShade", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htIceShade"
        let p = WorldCoords3D.place(.well)
        let roof = GeometryKit3D.shadeCloth()
        roof.position = SCNVector3(p.x - 6.0, 2.4, p.z - 5.0)
        group.addChildNode(roof)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft cool stone + ice — never harsh black outlines.
    private static func polishIceHouseMaterials(on root: SCNNode) {
        let names = [
            "htIceHouse", "htIceBlocks", "htIceTongs", "htSawdustBins",
            "htIceRamp", "htIceLatch", "htIceDrain", "htIceShade",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("ice") || n.contains("block") {
                        mat.roughness.contents = NSNumber(value: 0.25)
                        mat.metalness.contents = NSNumber(value: 0.05)
                        mat.transparency = 0.55
                    } else if n.contains("metal") || n.contains("latch") || n.contains("tong") {
                        mat.roughness.contents = NSNumber(value: 0.5)
                        mat.metalness.contents = NSNumber(value: 0.45)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
