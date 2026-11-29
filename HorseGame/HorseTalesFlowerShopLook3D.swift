import SceneKit
import UIKit

/// Soft HT flower-shop accents at Frank’s — buckets, wreath, seed packets, wrap table, ribbons.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFlowerShopLook3D {

    static func applyAll(on root: SCNNode) {
        addBloomBuckets(on: root)
        addWreathStand(on: root)
        addSeedPackets(on: root)
        addWrapTable(on: root)
        addRibbonSpools(on: root)
        addPosyCrate(on: root)
        addWateringCanRow(on: root)
        addDisplayRisers(on: root)
        addPriceChalk(on: root)
        addTissueRolls(on: root)
        addClippers(on: root)
        addShadeUmbrella(on: root)
        polishFlowerShopMaterials(on: root)
    }

    private static func addBloomBuckets(on root: SCNNode) {
        if root.childNode(withName: "htBloomBuckets", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBloomBuckets"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let bucket = GeometryKit3D.flowerBloomBucket(index: i)
            bucket.position = SCNVector3(p.x - 3.0 + Float(i) * 0.7, 0, p.z + 3.5)
            group.addChildNode(bucket)
        }
        root.addChildNode(group)
    }

    private static func addWreathStand(on root: SCNNode) {
        if root.childNode(withName: "htWreathStand", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWreathStand"
        let p = WorldCoords3D.place(.frankGarden)
        let stand = GeometryKit3D.flowerWreathStand()
        stand.position = SCNVector3(p.x - 4.0, 0, p.z + 4.5)
        group.addChildNode(stand); root.addChildNode(group)
    }

    private static func addSeedPackets(on root: SCNNode) {
        if root.childNode(withName: "htSeedPackets", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeedPackets"
        let p = WorldCoords3D.place(.frankGarden)
        let rack = GeometryKit3D.seedPacketRack()
        rack.position = SCNVector3(p.x - 2.0, 1.0, p.z + 4.0)
        group.addChildNode(rack); root.addChildNode(group)
    }

    private static func addWrapTable(on root: SCNNode) {
        if root.childNode(withName: "htWrapTable", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWrapTable"
        let p = WorldCoords3D.place(.frankGarden)
        let table = GeometryKit3D.flowerWrapTable()
        table.position = SCNVector3(p.x - 3.5, 0, p.z + 5.2)
        group.addChildNode(table); root.addChildNode(group)
    }

    private static func addRibbonSpools(on root: SCNNode) {
        if root.childNode(withName: "htRibbonSpools", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRibbonSpools"
        let p = WorldCoords3D.place(.frankGarden)
        let spools = GeometryKit3D.ribbonSpoolRack()
        spools.position = SCNVector3(p.x - 2.5, 1.0, p.z + 5.0)
        group.addChildNode(spools); root.addChildNode(group)
    }

    private static func addPosyCrate(on root: SCNNode) {
        if root.childNode(withName: "htPosyCrate", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPosyCrate"
        let p = WorldCoords3D.place(.frankGarden)
        let crate = GeometryKit3D.posyCrate()
        crate.position = SCNVector3(p.x - 1.5, 0, p.z + 3.8)
        group.addChildNode(crate); root.addChildNode(group)
    }

    private static func addWateringCanRow(on root: SCNNode) {
        if root.childNode(withName: "htFlowerCans", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlowerCans"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let can = GeometryKit3D.flowerWateringCan(index: i)
            can.position = SCNVector3(p.x - 4.5 + Float(i) * 0.6, 0, p.z + 3.2)
            group.addChildNode(can)
        }
        root.addChildNode(group)
    }

    private static func addDisplayRisers(on root: SCNNode) {
        if root.childNode(withName: "htDisplayRisers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDisplayRisers"
        let p = WorldCoords3D.place(.frankGarden)
        let risers = GeometryKit3D.flowerDisplayRisers()
        risers.position = SCNVector3(p.x - 3.0, 0, p.z + 2.8)
        group.addChildNode(risers); root.addChildNode(group)
    }

    private static func addPriceChalk(on root: SCNNode) {
        if root.childNode(withName: "htFlowerChalk", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlowerChalk"
        let p = WorldCoords3D.place(.frankGarden)
        let chalk = GeometryKit3D.flowerPriceChalk()
        chalk.position = SCNVector3(p.x - 1.8, 1.2, p.z + 4.5)
        group.addChildNode(chalk); root.addChildNode(group)
    }

    private static func addTissueRolls(on root: SCNNode) {
        if root.childNode(withName: "htTissueRolls", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTissueRolls"
        let p = WorldCoords3D.place(.frankGarden)
        let rolls = GeometryKit3D.wrapTissueRolls()
        rolls.position = SCNVector3(p.x - 3.0, 0.9, p.z + 5.0)
        group.addChildNode(rolls); root.addChildNode(group)
    }

    private static func addClippers(on root: SCNNode) {
        if root.childNode(withName: "htFlowerClippers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlowerClippers"
        let p = WorldCoords3D.place(.frankGarden)
        let clip = GeometryKit3D.flowerClippers()
        clip.position = SCNVector3(p.x - 3.8, 0.9, p.z + 5.0)
        group.addChildNode(clip); root.addChildNode(group)
    }

    private static func addShadeUmbrella(on root: SCNNode) {
        if root.childNode(withName: "htFlowerUmbrella", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlowerUmbrella"
        let p = WorldCoords3D.place(.frankGarden)
        let umb = GeometryKit3D.flowerShadeUmbrella()
        umb.position = SCNVector3(p.x - 2.8, 0, p.z + 4.2)
        group.addChildNode(umb); root.addChildNode(group)
    }

    private static func polishFlowerShopMaterials(on root: SCNNode) {
        let names = [
            "htBloomBuckets", "htWreathStand", "htSeedPackets", "htWrapTable",
            "htRibbonSpools", "htPosyCrate", "htFlowerCans", "htDisplayRisers",
            "htFlowerChalk", "htTissueRolls", "htFlowerClippers", "htFlowerUmbrella",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("bloom") || n.contains("petal") || n.contains("flower") {
                        mat.roughness.contents = NSNumber(value: 0.85)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.03)
                    }
                }
            }
        }
    }
}
