import SceneKit
import UIKit

/// Soft HT garden accents — plots, trellis, planters, scarecrow, herb rows.
/// Sibling post-build only; never owns RanchSCNWorld densify or #43 biome configs.
enum HorseTalesGardenLook3D {

    static func applyAll(on root: SCNNode) {
        addFrankPlotBeds(on: root)
        addTrellisArch(on: root)
        addHerbRowPlanters(on: root)
        addScarecrowAccent(on: root)
        addOrchardCrateStack(on: root)
        addLawnFlowerBeds(on: root)
        addCompostBin(on: root)
        polishGardenMaterials(on: root)
    }

    // MARK: - Frank plots

    /// Soft raised garden beds at Frank’s plots — dry soil, never pond-green.
    private static func addFrankPlotBeds(on root: SCNNode) {
        if root.childNode(withName: "htFrankPlots", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFrankPlots"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let bed = GeometryKit3D.raisedGardenBed()
            bed.position = SCNVector3(
                p.x + Float(i % 2) * 2.4 - 1.2,
                0,
                p.z + Float(i / 2) * 2.0 - 1.0
            )
            bed.eulerAngles.y = Float(i) * 0.05
            group.addChildNode(bed)
            // Soft crop greens
            for k in 0..<5 {
                let puff = GeometryKit3D.foliagePuff(
                    radius: 0.12,
                    material: Materials3D.foliage(UIColor(red: 0.32, green: 0.55, blue: 0.28, alpha: 1))
                )
                puff.position = SCNVector3(
                    p.x + Float(i % 2) * 2.4 - 1.2 + Float(k) * 0.35 - 0.7,
                    0.35,
                    p.z + Float(i / 2) * 2.0 - 1.0
                )
                puff.scale = SCNVector3(0.55, 0.45, 0.55)
                group.addChildNode(puff)
            }
        }
        root.addChildNode(group)
    }

    // MARK: - Trellis

    /// Soft garden trellis arch — ranch wood, climbing foliage puffs.
    private static func addTrellisArch(on root: SCNNode) {
        if root.childNode(withName: "htTrellisArch", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrellisArch"
        let p = WorldCoords3D.place(.gardenPlots)
        let trellis = GeometryKit3D.trellisArch()
        trellis.position = SCNVector3(p.x, 0, p.z + 1.5)
        group.addChildNode(trellis)
        for i in 0..<6 {
            let vine = GeometryKit3D.foliagePuff(radius: 0.18)
            vine.position = SCNVector3(
                p.x + Float(i % 3) * 0.5 - 0.5,
                1.2 + Float(i / 3) * 0.6,
                p.z + 1.5
            )
            vine.scale = SCNVector3(0.7, 0.6, 0.7)
            group.addChildNode(vine)
        }
        root.addChildNode(group)
    }

    // MARK: - Herb planters

    /// Soft herb planters near house kitchen porch.
    private static func addHerbRowPlanters(on root: SCNNode) {
        if root.childNode(withName: "htHerbPlanters", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHerbPlanters"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let pot = GeometryKit3D.herbPlanter()
            pot.position = SCNVector3(p.x - 2.5 + Float(i) * 0.55, 0, p.z + 3.2)
            group.addChildNode(pot)
        }
        root.addChildNode(group)
    }

    // MARK: - Scarecrow

    /// Soft scarecrow silhouette in meadow garden — HT charm, semi-cartoon.
    private static func addScarecrowAccent(on root: SCNNode) {
        if root.childNode(withName: "htScarecrow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htScarecrow"
        let p = WorldCoords3D.place(.frankGarden)
        let crow = GeometryKit3D.scarecrow()
        crow.position = SCNVector3(p.x + 3.5, 0, p.z - 2.0)
        crow.eulerAngles.y = 0.4
        group.addChildNode(crow)
        root.addChildNode(group)
    }

    // MARK: - Orchard crates

    /// Soft fruit crate stack at orchard — ranch wood boxes.
    private static func addOrchardCrateStack(on root: SCNNode) {
        if root.childNode(withName: "htOrchardCrates", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchardCrates"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<6 {
            let crate = GeometryKit3D.fruitCrate()
            crate.position = SCNVector3(
                p.x - 2.0 + Float(i % 2) * 0.7,
                0.2 + Float(i / 2) * 0.4,
                p.z + 2.0 + Float(i % 3) * 0.15
            )
            crate.eulerAngles.y = Float(i) * 0.2
            group.addChildNode(crate)
        }
        root.addChildNode(group)
    }

    // MARK: - Lawn flower beds

    /// Soft curved flower beds on lawn — meadow blooms, ranch neutrals.
    private static func addLawnFlowerBeds(on root: SCNNode) {
        if root.childNode(withName: "htLawnBeds", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLawnBeds"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let a = Float(i) / 8 * .pi * 2
            let bed = GeometryKit3D.raisedGardenBed(width: 1.0, length: 0.55, height: 0.18)
            bed.position = SCNVector3(p.x + cos(a) * 4.5, 0, p.z + sin(a) * 3.2)
            bed.eulerAngles.y = a
            group.addChildNode(bed)
            let flower = GeometryKit3D.flowerTuft(scale: 0.9)
            flower.position = SCNVector3(p.x + cos(a) * 4.5, 0.25, p.z + sin(a) * 3.2)
            group.addChildNode(flower)
        }
        root.addChildNode(group)
    }

    // MARK: - Compost

    /// Soft compost bin near garden plots — dry wood, soft mulch top.
    private static func addCompostBin(on root: SCNNode) {
        if root.childNode(withName: "htCompostBin", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCompostBin"
        let p = WorldCoords3D.place(.gardenPlots)
        let bin = GeometryKit3D.compostBin()
        bin.position = SCNVector3(p.x - 3.0, 0, p.z - 1.5)
        group.addChildNode(bin)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft garden material polish — dry soil, matte foliage, no plastic pots.
    private static func polishGardenMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("garden") || name.contains("plot") || name.contains("planter")
                || name.contains("trellis") || name.contains("crate") || name.contains("compost")
                || name.contains("scarecrow") || name.contains("herb") else { return }
            for mat in geo.materials {
                mat.lightingModel = .physicallyBased
                if name.contains("soil") || name.contains("mulch") || name.contains("compost") {
                    mat.roughness.contents = NSNumber(value: 0.96)
                    mat.metalness.contents = NSNumber(value: 0.0)
                    mat.lightingModel = .lambert
                } else if name.contains("foliage") || name.contains("crop") || name.contains("leaf") {
                    mat.roughness.contents = NSNumber(value: 0.92)
                    if mat.multiply.contents == nil {
                        mat.multiply.contents = RanchPalette.htFoliageMultiply
                    }
                } else {
                    mat.roughness.contents = NSNumber(value: 0.82)
                    mat.metalness.contents = NSNumber(value: 0.02)
                }
            }
        }
    }
}
