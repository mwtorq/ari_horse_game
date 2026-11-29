import SceneKit
import UIKit

/// Soft HT SoftSaltMeadowCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaltMeadowCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSltBlooms(on: root)
        addSltStems(on: root)
        addSltLeaves(on: root)
        addSltBees(on: root)
        addSltDew(on: root)
        addSltGrass(on: root)
        addSltButterfly(on: root)
        addSltStone(on: root)
        addSltSoil(on: root)
        addSltCloth(on: root)
        addSltBase(on: root)
        addSltShadow(on: root)
        polishSoftSaltMeadowCrestMaterials(on: root)
    }

    private static func addSltBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSltBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSltBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaltMeadowCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSltStems(on root: SCNNode) {
        if root.childNode(withName: "htSltStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSltStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaltMeadowCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSltLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSltLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSltLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaltMeadowCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSltBees(on root: SCNNode) {
        if root.childNode(withName: "htSltBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSltBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaltMeadowCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSltDew(on root: SCNNode) {
        if root.childNode(withName: "htSltDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSltDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaltMeadowCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSltGrass(on root: SCNNode) {
        if root.childNode(withName: "htSltGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSltGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaltMeadowCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSltButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSltButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSltButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaltMeadowCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSltStone(on root: SCNNode) {
        if root.childNode(withName: "htSltStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSltStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaltMeadowCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSltSoil(on root: SCNNode) {
        if root.childNode(withName: "htSltSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSltSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaltMeadowCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSltCloth(on root: SCNNode) {
        if root.childNode(withName: "htSltCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSltCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaltMeadowCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSltBase(on root: SCNNode) {
        if root.childNode(withName: "htSltBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSltBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaltMeadowCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSltShadow(on root: SCNNode) {
        if root.childNode(withName: "htSltShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSltShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaltMeadowCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaltMeadowCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
