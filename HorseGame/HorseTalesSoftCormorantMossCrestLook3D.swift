import SceneKit
import UIKit

/// Soft HT SoftCormorantMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCormorantMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIauBlooms(on: root)
        addIauStems(on: root)
        addIauLeaves(on: root)
        addIauBees(on: root)
        addIauDew(on: root)
        addIauGrass(on: root)
        addIauButterfly(on: root)
        addIauStone(on: root)
        addIauSoil(on: root)
        addIauCloth(on: root)
        addIauBase(on: root)
        addIauShadow(on: root)
        polishSoftCormorantMossCrestMaterials(on: root)
    }

    private static func addIauBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIauBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIauBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCormorantMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIauStems(on root: SCNNode) {
        if root.childNode(withName: "htIauStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIauStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCormorantMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIauLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIauLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIauLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCormorantMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIauBees(on root: SCNNode) {
        if root.childNode(withName: "htIauBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIauBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCormorantMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIauDew(on root: SCNNode) {
        if root.childNode(withName: "htIauDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIauDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCormorantMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIauGrass(on root: SCNNode) {
        if root.childNode(withName: "htIauGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIauGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCormorantMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIauButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIauButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIauButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCormorantMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIauStone(on root: SCNNode) {
        if root.childNode(withName: "htIauStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIauStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCormorantMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIauSoil(on root: SCNNode) {
        if root.childNode(withName: "htIauSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIauSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCormorantMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIauCloth(on root: SCNNode) {
        if root.childNode(withName: "htIauCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIauCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCormorantMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIauBase(on root: SCNNode) {
        if root.childNode(withName: "htIauBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIauBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCormorantMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIauShadow(on root: SCNNode) {
        if root.childNode(withName: "htIauShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIauShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCormorantMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCormorantMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
