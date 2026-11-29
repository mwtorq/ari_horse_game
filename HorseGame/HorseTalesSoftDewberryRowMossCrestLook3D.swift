import SceneKit
import UIKit

/// Soft HT SoftDewberryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDewberryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKXBlooms(on: root)
        addAKXStems(on: root)
        addAKXLeaves(on: root)
        addAKXBees(on: root)
        addAKXDew(on: root)
        addAKXGrass(on: root)
        addAKXButterfly(on: root)
        addAKXStone(on: root)
        addAKXSoil(on: root)
        addAKXCloth(on: root)
        addAKXBase(on: root)
        addAKXShadow(on: root)
        polishSoftDewberryRowMossCrestMaterials(on: root)
    }

    private static func addAKXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDewberryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKXStems(on root: SCNNode) {
        if root.childNode(withName: "htAKXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDewberryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDewberryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKXBees(on root: SCNNode) {
        if root.childNode(withName: "htAKXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDewberryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKXDew(on root: SCNNode) {
        if root.childNode(withName: "htAKXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDewberryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKXGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDewberryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDewberryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKXStone(on root: SCNNode) {
        if root.childNode(withName: "htAKXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDewberryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKXSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDewberryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKXCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDewberryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKXBase(on root: SCNNode) {
        if root.childNode(withName: "htAKXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDewberryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKXShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDewberryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDewberryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
