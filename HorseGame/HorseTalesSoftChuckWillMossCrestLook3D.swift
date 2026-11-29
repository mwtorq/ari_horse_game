import SceneKit
import UIKit

/// Soft HT SoftChuckWillMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChuckWillMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKSBlooms(on: root)
        addBKSStems(on: root)
        addBKSLeaves(on: root)
        addBKSBees(on: root)
        addBKSDew(on: root)
        addBKSGrass(on: root)
        addBKSButterfly(on: root)
        addBKSStone(on: root)
        addBKSSoil(on: root)
        addBKSCloth(on: root)
        addBKSBase(on: root)
        addBKSShadow(on: root)
        polishSoftChuckWillMossCrestMaterials(on: root)
    }

    private static func addBKSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKSBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softChuckWillMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKSStems(on root: SCNNode) {
        if root.childNode(withName: "htBKSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKSStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softChuckWillMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKSLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softChuckWillMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKSBees(on root: SCNNode) {
        if root.childNode(withName: "htBKSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKSBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softChuckWillMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKSDew(on root: SCNNode) {
        if root.childNode(withName: "htBKSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKSDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softChuckWillMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKSGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softChuckWillMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKSButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softChuckWillMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKSStone(on root: SCNNode) {
        if root.childNode(withName: "htBKSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKSStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softChuckWillMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKSSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChuckWillMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKSCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChuckWillMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKSBase(on root: SCNNode) {
        if root.childNode(withName: "htBKSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKSBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChuckWillMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKSShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChuckWillMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChuckWillMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
