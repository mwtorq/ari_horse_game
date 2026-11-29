import SceneKit
import UIKit

/// Soft HT SoftCoverSlipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoverSlipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLJBlooms(on: root)
        addCLJStems(on: root)
        addCLJLeaves(on: root)
        addCLJBees(on: root)
        addCLJDew(on: root)
        addCLJGrass(on: root)
        addCLJButterfly(on: root)
        addCLJStone(on: root)
        addCLJSoil(on: root)
        addCLJCloth(on: root)
        addCLJBase(on: root)
        addCLJShadow(on: root)
        polishSoftCoverSlipMossCrestMaterials(on: root)
    }

    private static func addCLJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLJBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoverSlipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLJStems(on root: SCNNode) {
        if root.childNode(withName: "htCLJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLJStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoverSlipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLJLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoverSlipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLJBees(on root: SCNNode) {
        if root.childNode(withName: "htCLJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLJBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoverSlipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLJDew(on root: SCNNode) {
        if root.childNode(withName: "htCLJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLJDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoverSlipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLJGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoverSlipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLJButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoverSlipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLJStone(on root: SCNNode) {
        if root.childNode(withName: "htCLJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLJStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoverSlipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLJSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoverSlipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLJCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoverSlipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLJBase(on root: SCNNode) {
        if root.childNode(withName: "htCLJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLJBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoverSlipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLJShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoverSlipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoverSlipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
