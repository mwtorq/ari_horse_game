import SceneKit
import UIKit

/// Soft HT SoftTankDrainAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTankDrainAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMGBlooms(on: root)
        addEMGStems(on: root)
        addEMGLeaves(on: root)
        addEMGBees(on: root)
        addEMGDew(on: root)
        addEMGGrass(on: root)
        addEMGButterfly(on: root)
        addEMGStone(on: root)
        addEMGSoil(on: root)
        addEMGCloth(on: root)
        addEMGBase(on: root)
        addEMGShadow(on: root)
        polishSoftTankDrainAirMossCrestMaterials(on: root)
    }

    private static func addEMGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTankDrainAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMGStems(on root: SCNNode) {
        if root.childNode(withName: "htEMGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTankDrainAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTankDrainAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMGBees(on root: SCNNode) {
        if root.childNode(withName: "htEMGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTankDrainAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMGDew(on root: SCNNode) {
        if root.childNode(withName: "htEMGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTankDrainAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMGGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTankDrainAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTankDrainAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMGStone(on root: SCNNode) {
        if root.childNode(withName: "htEMGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTankDrainAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMGSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTankDrainAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMGCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTankDrainAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMGBase(on root: SCNNode) {
        if root.childNode(withName: "htEMGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTankDrainAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMGShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTankDrainAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTankDrainAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
