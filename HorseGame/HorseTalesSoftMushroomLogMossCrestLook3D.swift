import SceneKit
import UIKit

/// Soft HT SoftMushroomLogMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMushroomLogMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPWBlooms(on: root)
        addDPWStems(on: root)
        addDPWLeaves(on: root)
        addDPWBees(on: root)
        addDPWDew(on: root)
        addDPWGrass(on: root)
        addDPWButterfly(on: root)
        addDPWStone(on: root)
        addDPWSoil(on: root)
        addDPWCloth(on: root)
        addDPWBase(on: root)
        addDPWShadow(on: root)
        polishSoftMushroomLogMossCrestMaterials(on: root)
    }

    private static func addDPWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMushroomLogMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPWStems(on root: SCNNode) {
        if root.childNode(withName: "htDPWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMushroomLogMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMushroomLogMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPWBees(on root: SCNNode) {
        if root.childNode(withName: "htDPWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMushroomLogMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPWDew(on root: SCNNode) {
        if root.childNode(withName: "htDPWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMushroomLogMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMushroomLogMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMushroomLogMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPWStone(on root: SCNNode) {
        if root.childNode(withName: "htDPWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMushroomLogMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMushroomLogMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMushroomLogMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPWBase(on root: SCNNode) {
        if root.childNode(withName: "htDPWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMushroomLogMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMushroomLogMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMushroomLogMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
