import SceneKit
import UIKit

/// Soft HT SoftFirocoxibVialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFirocoxibVialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHPBlooms(on: root)
        addGHPStems(on: root)
        addGHPLeaves(on: root)
        addGHPBees(on: root)
        addGHPDew(on: root)
        addGHPGrass(on: root)
        addGHPButterfly(on: root)
        addGHPStone(on: root)
        addGHPSoil(on: root)
        addGHPCloth(on: root)
        addGHPBase(on: root)
        addGHPShadow(on: root)
        polishSoftFirocoxibVialMossCrestMaterials(on: root)
    }

    private static func addGHPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFirocoxibVialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHPStems(on root: SCNNode) {
        if root.childNode(withName: "htGHPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFirocoxibVialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFirocoxibVialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHPBees(on root: SCNNode) {
        if root.childNode(withName: "htGHPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFirocoxibVialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHPDew(on root: SCNNode) {
        if root.childNode(withName: "htGHPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFirocoxibVialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFirocoxibVialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFirocoxibVialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHPStone(on root: SCNNode) {
        if root.childNode(withName: "htGHPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFirocoxibVialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFirocoxibVialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFirocoxibVialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHPBase(on root: SCNNode) {
        if root.childNode(withName: "htGHPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFirocoxibVialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFirocoxibVialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFirocoxibVialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
