import SceneKit
import UIKit

/// Soft HT SoftHeadlampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeadlampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRqiBlooms(on: root)
        addRqiStems(on: root)
        addRqiLeaves(on: root)
        addRqiBees(on: root)
        addRqiDew(on: root)
        addRqiGrass(on: root)
        addRqiButterfly(on: root)
        addRqiStone(on: root)
        addRqiSoil(on: root)
        addRqiCloth(on: root)
        addRqiBase(on: root)
        addRqiShadow(on: root)
        polishSoftHeadlampMossCrestMaterials(on: root)
    }

    private static func addRqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeadlampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRqiStems(on root: SCNNode) {
        if root.childNode(withName: "htRqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeadlampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeadlampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRqiBees(on root: SCNNode) {
        if root.childNode(withName: "htRqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeadlampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRqiDew(on root: SCNNode) {
        if root.childNode(withName: "htRqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeadlampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htRqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeadlampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeadlampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRqiStone(on root: SCNNode) {
        if root.childNode(withName: "htRqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeadlampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htRqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHeadlampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htRqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHeadlampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRqiBase(on root: SCNNode) {
        if root.childNode(withName: "htRqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHeadlampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htRqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHeadlampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeadlampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
