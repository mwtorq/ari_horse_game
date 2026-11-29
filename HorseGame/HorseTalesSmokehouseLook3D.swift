import SceneKit
import UIKit

/// Soft HT smokehouse accents near forest/barn — smoke shed, racks, woodpile, chimney, brine barrels.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSmokehouseLook3D {

    static func applyAll(on root: SCNNode) {
        addSmokeShed(on: root)
        addSmokeRacks(on: root)
        addWoodPile(on: root)
        addSmokeChimney(on: root)
        addBrineBarrels(on: root)
        addSmokeHaze(on: root)
        addButcheryTable(on: root)
        addSaltBin(on: root)
        addAshPit(on: root)
        addMeatHooks(on: root)
        polishSmokehouseMaterials(on: root)
    }

    // MARK: - Ash pit

    /// Soft ash / ember pit outside shed door.
    private static func addAshPit(on root: SCNNode) {
        if root.childNode(withName: "htAshPit", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htAshPit"
        let p = WorldCoords3D.place(.forest)
        let pit = GeometryKit3D.ashPit()
        pit.position = SCNVector3(p.x - 9.0, 0, p.z + 4.8)
        group.addChildNode(pit)
        root.addChildNode(group)
    }

    // MARK: - Meat hooks

    /// Soft outdoor meat-hook rail.
    private static func addMeatHooks(on root: SCNNode) {
        if root.childNode(withName: "htMeatHooks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeatHooks"
        let p = WorldCoords3D.place(.forest)
        let rail = GeometryKit3D.meatHookRail()
        rail.position = SCNVector3(p.x - 11.0, 1.8, p.z + 7.0)
        group.addChildNode(rail)
        root.addChildNode(group)
    }

    // MARK: - Shed

    /// Soft smokehouse shed.
    private static func addSmokeShed(on root: SCNNode) {
        if root.childNode(withName: "htSmokeShed", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSmokeShed"
        let p = WorldCoords3D.place(.forest)
        let shed = GeometryKit3D.smokeShed()
        shed.position = SCNVector3(p.x - 10.0, 0, p.z + 6.0)
        group.addChildNode(shed)
        root.addChildNode(group)
    }

    // MARK: - Racks

    /// Soft hanging smoke racks.
    private static func addSmokeRacks(on root: SCNNode) {
        if root.childNode(withName: "htSmokeRacks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSmokeRacks"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let rack = GeometryKit3D.smokeRack()
            rack.position = SCNVector3(p.x - 10.5 + Float(i) * 0.8, 1.4, p.z + 6.0)
            group.addChildNode(rack)
        }
        root.addChildNode(group)
    }

    // MARK: - Woodpile

    /// Soft smoking woodpile.
    private static func addWoodPile(on root: SCNNode) {
        if root.childNode(withName: "htSmokeWood", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSmokeWood"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<6 {
            let log = GeometryKit3D.mossyLog(length: 1.2)
            log.position = SCNVector3(
                p.x - 8.0 + Float(i % 3) * 0.5,
                Float(i / 3) * 0.35,
                p.z + 4.5
            )
            group.addChildNode(log)
        }
        root.addChildNode(group)
    }

    // MARK: - Chimney

    /// Soft smoke chimney with soft haze.
    private static func addSmokeChimney(on root: SCNNode) {
        if root.childNode(withName: "htSmokeChimney", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSmokeChimney"
        let p = WorldCoords3D.place(.forest)
        let chimney = GeometryKit3D.smithyChimney()
        chimney.scale = SCNVector3(0.7, 0.8, 0.7)
        chimney.position = SCNVector3(p.x - 10.0, 0, p.z + 7.2)
        group.addChildNode(chimney)
        root.addChildNode(group)
    }

    // MARK: - Brine barrels

    /// Soft brine barrels.
    private static func addBrineBarrels(on root: SCNNode) {
        if root.childNode(withName: "htBrineBarrels", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBrineBarrels"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let barrel = GeometryKit3D.wineBarrel()
            barrel.position = SCNVector3(p.x - 12.0 + Float(i) * 0.9, 0, p.z + 5.0)
            group.addChildNode(barrel)
        }
        root.addChildNode(group)
    }

    // MARK: - Haze

    /// Soft smoke haze cards — additive, no harsh black.
    private static func addSmokeHaze(on root: SCNNode) {
        if root.childNode(withName: "htSmokeHaze", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSmokeHaze"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let haze = SCNNode(geometry: SCNPlane(width: 1.5, height: 1.2))
            let m = SCNMaterial()
            m.lightingModel = .constant
            m.diffuse.contents = TextureFactory3D.smokePuff
            m.transparency = 0.4
            m.blendMode = .add
            m.isDoubleSided = true
            haze.geometry?.firstMaterial = m
            haze.position = SCNVector3(p.x - 10.0 + Float(i) * 0.4, 3.0 + Float(i) * 0.3, p.z + 7.0)
            haze.castsShadow = false
            haze.name = "htSmokeHaze-\(i)"
            group.addChildNode(haze)
        }
        root.addChildNode(group)
    }

    // MARK: - Butchery table

    /// Soft butchery / prep table.
    private static func addButcheryTable(on root: SCNNode) {
        if root.childNode(withName: "htButcheryTable", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htButcheryTable"
        let p = WorldCoords3D.place(.forest)
        let table = GeometryKit3D.examTable()
        table.position = SCNVector3(p.x - 11.5, 0, p.z + 4.0)
        group.addChildNode(table)
        root.addChildNode(group)
    }

    // MARK: - Salt bin

    /// Soft salt / cure bin.
    private static func addSaltBin(on root: SCNNode) {
        if root.childNode(withName: "htSaltBin", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSaltBin"
        let p = WorldCoords3D.place(.forest)
        let bin = GeometryKit3D.sawdustBin()
        bin.position = SCNVector3(p.x - 12.5, 0, p.z + 6.5)
        group.addChildNode(bin)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft dry wood + cool smoke haze — ranch neutrals.
    private static func polishSmokehouseMaterials(on root: SCNNode) {
        let names = [
            "htSmokeShed", "htSmokeRacks", "htSmokeWood", "htSmokeChimney",
            "htBrineBarrels", "htSmokeHaze", "htButcheryTable", "htSaltBin",
            "htAshPit", "htMeatHooks",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("haze") || n.contains("smoke") {
                        mat.lightingModel = .constant
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
