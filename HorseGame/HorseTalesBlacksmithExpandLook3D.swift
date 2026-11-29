import SceneKit
import UIKit

/// Soft HT blacksmith-expand accents at Mark’s — anvil stump, coal hopper, scrap, shoes, grind wheel.
/// Sibling post-build only; expands SmithyLook without densify ownership of RanchSCNWorld / #44.
enum HorseTalesBlacksmithExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addAnvilStump(on: root)
        addCoalHopper(on: root)
        addScrapPile(on: root)
        addHorseshoeRack(on: root)
        addGrindWheel(on: root)
        addRivetBins(on: root)
        addFluxPot(on: root)
        addHardieTools(on: root)
        addClinkerBucket(on: root)
        addForgeHood(on: root)
        addWaterCoolingCoil(on: root)
        addNailKeg(on: root)
        polishBlacksmithExpandMaterials(on: root)
    }

    // MARK: - Anvil stump

    /// Soft anvil on oak stump.
    private static func addAnvilStump(on root: SCNNode) {
        if root.childNode(withName: "htAnvilStump", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htAnvilStump"
        let p = WorldCoords3D.place(.markEquipment)
        let anvil = GeometryKit3D.anvilOnStump()
        anvil.position = SCNVector3(p.x - 4.0, 0, p.z - 1.0)
        group.addChildNode(anvil)
        root.addChildNode(group)
    }

    // MARK: - Coal hopper

    /// Soft coal / coke hopper.
    private static func addCoalHopper(on root: SCNNode) {
        if root.childNode(withName: "htCoalHopper", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCoalHopper"
        let p = WorldCoords3D.place(.markEquipment)
        let hopper = GeometryKit3D.coalHopper()
        hopper.position = SCNVector3(p.x - 5.0, 0, p.z - 4.0)
        group.addChildNode(hopper)
        root.addChildNode(group)
    }

    // MARK: - Scrap pile

    /// Soft iron scrap pile.
    private static func addScrapPile(on root: SCNNode) {
        if root.childNode(withName: "htScrapPile", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htScrapPile"
        let p = WorldCoords3D.place(.markEquipment)
        let scrap = GeometryKit3D.ironScrapPile()
        scrap.position = SCNVector3(p.x - 6.5, 0, p.z - 3.5)
        group.addChildNode(scrap)
        root.addChildNode(group)
    }

    // MARK: - Horseshoe rack

    /// Soft finished horseshoe rack.
    private static func addHorseshoeRack(on root: SCNNode) {
        if root.childNode(withName: "htHorseshoeRack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHorseshoeRack"
        let p = WorldCoords3D.place(.markEquipment)
        let rack = GeometryKit3D.horseshoeDisplayRack()
        rack.position = SCNVector3(p.x - 3.0, 1.2, p.z - 2.5)
        group.addChildNode(rack)
        root.addChildNode(group)
    }

    // MARK: - Grind wheel

    /// Soft treadle grinding wheel.
    private static func addGrindWheel(on root: SCNNode) {
        if root.childNode(withName: "htGrindWheel", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGrindWheel"
        let p = WorldCoords3D.place(.markEquipment)
        let wheel = GeometryKit3D.treadleGrindWheel()
        wheel.position = SCNVector3(p.x - 2.5, 0, p.z - 1.5)
        group.addChildNode(wheel)
        root.addChildNode(group)
    }

    // MARK: - Rivet bins

    /// Soft rivet / nail bins.
    private static func addRivetBins(on root: SCNNode) {
        if root.childNode(withName: "htRivetBins", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRivetBins"
        let p = WorldCoords3D.place(.markEquipment)
        for i in 0..<3 {
            let bin = GeometryKit3D.rivetBin(index: i)
            bin.position = SCNVector3(p.x - 3.8 + Float(i) * 0.45, 0.85, p.z - 0.8)
            group.addChildNode(bin)
        }
        root.addChildNode(group)
    }

    // MARK: - Flux pot

    /// Soft flux / borax pot.
    private static func addFluxPot(on root: SCNNode) {
        if root.childNode(withName: "htFluxPot", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFluxPot"
        let p = WorldCoords3D.place(.markEquipment)
        let pot = GeometryKit3D.fluxPot()
        pot.position = SCNVector3(p.x - 4.8, 0, p.z - 0.5)
        group.addChildNode(pot)
        root.addChildNode(group)
    }

    // MARK: - Hardie tools

    /// Soft hardie / fuller tool set.
    private static func addHardieTools(on root: SCNNode) {
        if root.childNode(withName: "htHardieTools", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHardieTools"
        let p = WorldCoords3D.place(.markEquipment)
        let tools = GeometryKit3D.hardieToolSet()
        tools.position = SCNVector3(p.x - 4.2, 0.9, p.z - 1.2)
        group.addChildNode(tools)
        root.addChildNode(group)
    }

    // MARK: - Clinker bucket

    /// Soft clinker / ash bucket.
    private static func addClinkerBucket(on root: SCNNode) {
        if root.childNode(withName: "htClinkerBucket", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htClinkerBucket"
        let p = WorldCoords3D.place(.markEquipment)
        let bucket = GeometryKit3D.ranchBucket(
            color: UIColor(red: 0.3, green: 0.28, blue: 0.26, alpha: 1)
        )
        bucket.position = SCNVector3(p.x - 5.2, 0, p.z - 2.0)
        group.addChildNode(bucket)
        root.addChildNode(group)
    }

    // MARK: - Forge hood

    /// Soft forge smoke hood extension.
    private static func addForgeHood(on root: SCNNode) {
        if root.childNode(withName: "htForgeHood", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htForgeHood"
        let p = WorldCoords3D.place(.markEquipment)
        let hood = GeometryKit3D.forgeSmokeHood()
        hood.position = SCNVector3(p.x - 4.5, 2.2, p.z - 2.8)
        group.addChildNode(hood)
        root.addChildNode(group)
    }

    // MARK: - Cooling coil

    /// Soft water cooling coil accent.
    private static func addWaterCoolingCoil(on root: SCNNode) {
        if root.childNode(withName: "htCoolingCoil", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCoolingCoil"
        let p = WorldCoords3D.place(.markEquipment)
        let coil = GeometryKit3D.waterCoolingCoil()
        coil.position = SCNVector3(p.x - 5.8, 0.8, p.z - 1.2)
        group.addChildNode(coil)
        root.addChildNode(group)
    }

    // MARK: - Nail keg

    /// Soft nail keg.
    private static func addNailKeg(on root: SCNNode) {
        if root.childNode(withName: "htNailKeg", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htNailKeg"
        let p = WorldCoords3D.place(.markEquipment)
        let keg = GeometryKit3D.nailKeg()
        keg.position = SCNVector3(p.x - 2.8, 0, p.z - 3.0)
        group.addChildNode(keg)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft iron satin + warm forge — ranch neutrals, no chrome.
    private static func polishBlacksmithExpandMaterials(on root: SCNNode) {
        let names = [
            "htAnvilStump", "htCoalHopper", "htScrapPile", "htHorseshoeRack",
            "htGrindWheel", "htRivetBins", "htFluxPot", "htHardieTools",
            "htClinkerBucket", "htForgeHood", "htCoolingCoil", "htNailKeg",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("iron") || n.contains("anvil") || n.contains("shoe") || n.contains("scrap") {
                        mat.roughness.contents = NSNumber(value: 0.55)
                        mat.metalness.contents = NSNumber(value: 0.35)
                    } else if n.contains("coal") || n.contains("clinker") {
                        mat.roughness.contents = NSNumber(value: 0.95)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else if n.contains("grind") || n.contains("wheel") {
                        mat.roughness.contents = NSNumber(value: 0.8)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.85)
                        mat.metalness.contents = NSNumber(value: 0.05)
                    }
                }
            }
        }
    }
}
