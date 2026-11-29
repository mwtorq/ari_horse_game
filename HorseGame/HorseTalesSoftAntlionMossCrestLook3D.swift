import SceneKit
import UIKit

/// Soft HT SoftAntlionMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAntlionMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKhwBlooms(on: root)
        addKhwStems(on: root)
        addKhwLeaves(on: root)
        addKhwBees(on: root)
        addKhwDew(on: root)
        addKhwGrass(on: root)
        addKhwButterfly(on: root)
        addKhwStone(on: root)
        addKhwSoil(on: root)
        addKhwCloth(on: root)
        addKhwBase(on: root)
        addKhwShadow(on: root)
        polishSoftAntlionMossCrestMaterials(on: root)
    }

    private static func addKhwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKhwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAntlionMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKhwStems(on root: SCNNode) {
        if root.childNode(withName: "htKhwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAntlionMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKhwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKhwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAntlionMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKhwBees(on root: SCNNode) {
        if root.childNode(withName: "htKhwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAntlionMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKhwDew(on root: SCNNode) {
        if root.childNode(withName: "htKhwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAntlionMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKhwGrass(on root: SCNNode) {
        if root.childNode(withName: "htKhwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAntlionMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKhwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKhwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAntlionMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKhwStone(on root: SCNNode) {
        if root.childNode(withName: "htKhwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAntlionMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKhwSoil(on root: SCNNode) {
        if root.childNode(withName: "htKhwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAntlionMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKhwCloth(on root: SCNNode) {
        if root.childNode(withName: "htKhwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAntlionMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKhwBase(on root: SCNNode) {
        if root.childNode(withName: "htKhwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAntlionMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKhwShadow(on root: SCNNode) {
        if root.childNode(withName: "htKhwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAntlionMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAntlionMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
