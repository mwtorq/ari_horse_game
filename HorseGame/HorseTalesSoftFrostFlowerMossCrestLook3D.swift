import SceneKit
import UIKit

/// Soft HT SoftFrostFlowerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrostFlowerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFamBlooms(on: root)
        addFamStems(on: root)
        addFamLeaves(on: root)
        addFamBees(on: root)
        addFamDew(on: root)
        addFamGrass(on: root)
        addFamButterfly(on: root)
        addFamStone(on: root)
        addFamSoil(on: root)
        addFamCloth(on: root)
        addFamBase(on: root)
        addFamShadow(on: root)
        polishSoftFrostFlowerMossCrestMaterials(on: root)
    }

    private static func addFamBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFamBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFamBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrostFlowerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFamStems(on root: SCNNode) {
        if root.childNode(withName: "htFamStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFamStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrostFlowerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFamLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFamLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFamLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrostFlowerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFamBees(on root: SCNNode) {
        if root.childNode(withName: "htFamBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFamBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrostFlowerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFamDew(on root: SCNNode) {
        if root.childNode(withName: "htFamDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFamDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrostFlowerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFamGrass(on root: SCNNode) {
        if root.childNode(withName: "htFamGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFamGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrostFlowerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFamButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFamButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFamButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrostFlowerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFamStone(on root: SCNNode) {
        if root.childNode(withName: "htFamStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFamStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrostFlowerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFamSoil(on root: SCNNode) {
        if root.childNode(withName: "htFamSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFamSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFrostFlowerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFamCloth(on root: SCNNode) {
        if root.childNode(withName: "htFamCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFamCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFrostFlowerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFamBase(on root: SCNNode) {
        if root.childNode(withName: "htFamBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFamBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFrostFlowerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFamShadow(on root: SCNNode) {
        if root.childNode(withName: "htFamShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFamShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFrostFlowerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrostFlowerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
