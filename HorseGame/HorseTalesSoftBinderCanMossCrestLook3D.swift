import SceneKit
import UIKit

/// Soft HT SoftBinderCanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBinderCanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQCBlooms(on: root)
        addEQCStems(on: root)
        addEQCLeaves(on: root)
        addEQCBees(on: root)
        addEQCDew(on: root)
        addEQCGrass(on: root)
        addEQCButterfly(on: root)
        addEQCStone(on: root)
        addEQCSoil(on: root)
        addEQCCloth(on: root)
        addEQCBase(on: root)
        addEQCShadow(on: root)
        polishSoftBinderCanMossCrestMaterials(on: root)
    }

    private static func addEQCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBinderCanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQCStems(on root: SCNNode) {
        if root.childNode(withName: "htEQCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBinderCanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBinderCanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQCBees(on root: SCNNode) {
        if root.childNode(withName: "htEQCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBinderCanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQCDew(on root: SCNNode) {
        if root.childNode(withName: "htEQCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBinderCanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQCGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBinderCanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBinderCanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQCStone(on root: SCNNode) {
        if root.childNode(withName: "htEQCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBinderCanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQCSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBinderCanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQCCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBinderCanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQCBase(on root: SCNNode) {
        if root.childNode(withName: "htEQCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBinderCanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQCShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBinderCanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBinderCanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
