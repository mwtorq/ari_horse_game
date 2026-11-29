import SceneKit
import UIKit

/// Soft HT SoftSeedStartingTrayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeedStartingTrayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPGBlooms(on: root)
        addDPGStems(on: root)
        addDPGLeaves(on: root)
        addDPGBees(on: root)
        addDPGDew(on: root)
        addDPGGrass(on: root)
        addDPGButterfly(on: root)
        addDPGStone(on: root)
        addDPGSoil(on: root)
        addDPGCloth(on: root)
        addDPGBase(on: root)
        addDPGShadow(on: root)
        polishSoftSeedStartingTrayMossCrestMaterials(on: root)
    }

    private static func addDPGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeedStartingTrayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPGStems(on root: SCNNode) {
        if root.childNode(withName: "htDPGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeedStartingTrayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeedStartingTrayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPGBees(on root: SCNNode) {
        if root.childNode(withName: "htDPGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeedStartingTrayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPGDew(on root: SCNNode) {
        if root.childNode(withName: "htDPGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeedStartingTrayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeedStartingTrayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeedStartingTrayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPGStone(on root: SCNNode) {
        if root.childNode(withName: "htDPGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeedStartingTrayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSeedStartingTrayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSeedStartingTrayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPGBase(on root: SCNNode) {
        if root.childNode(withName: "htDPGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSeedStartingTrayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSeedStartingTrayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeedStartingTrayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
