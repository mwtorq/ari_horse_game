import SceneKit
import UIKit

/// Soft HT SoftCurbMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCurbMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSnxBlooms(on: root)
        addSnxStems(on: root)
        addSnxLeaves(on: root)
        addSnxBees(on: root)
        addSnxDew(on: root)
        addSnxGrass(on: root)
        addSnxButterfly(on: root)
        addSnxStone(on: root)
        addSnxSoil(on: root)
        addSnxCloth(on: root)
        addSnxBase(on: root)
        addSnxShadow(on: root)
        polishSoftCurbMossCrestMaterials(on: root)
    }

    private static func addSnxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSnxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCurbMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnxStems(on root: SCNNode) {
        if root.childNode(withName: "htSnxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCurbMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSnxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSnxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCurbMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSnxBees(on root: SCNNode) {
        if root.childNode(withName: "htSnxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCurbMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnxDew(on root: SCNNode) {
        if root.childNode(withName: "htSnxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCurbMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSnxGrass(on root: SCNNode) {
        if root.childNode(withName: "htSnxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCurbMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSnxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSnxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCurbMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnxStone(on root: SCNNode) {
        if root.childNode(withName: "htSnxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCurbMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSnxSoil(on root: SCNNode) {
        if root.childNode(withName: "htSnxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCurbMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnxCloth(on root: SCNNode) {
        if root.childNode(withName: "htSnxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCurbMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnxBase(on root: SCNNode) {
        if root.childNode(withName: "htSnxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCurbMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnxShadow(on root: SCNNode) {
        if root.childNode(withName: "htSnxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCurbMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCurbMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
