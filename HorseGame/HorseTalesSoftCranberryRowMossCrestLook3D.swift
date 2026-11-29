import SceneKit
import UIKit

/// Soft HT SoftCranberryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCranberryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKSBlooms(on: root)
        addAKSStems(on: root)
        addAKSLeaves(on: root)
        addAKSBees(on: root)
        addAKSDew(on: root)
        addAKSGrass(on: root)
        addAKSButterfly(on: root)
        addAKSStone(on: root)
        addAKSSoil(on: root)
        addAKSCloth(on: root)
        addAKSBase(on: root)
        addAKSShadow(on: root)
        polishSoftCranberryRowMossCrestMaterials(on: root)
    }

    private static func addAKSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCranberryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKSStems(on root: SCNNode) {
        if root.childNode(withName: "htAKSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCranberryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCranberryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKSBees(on root: SCNNode) {
        if root.childNode(withName: "htAKSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCranberryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKSDew(on root: SCNNode) {
        if root.childNode(withName: "htAKSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCranberryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKSGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCranberryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCranberryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKSStone(on root: SCNNode) {
        if root.childNode(withName: "htAKSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCranberryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKSSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCranberryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKSCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCranberryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKSBase(on root: SCNNode) {
        if root.childNode(withName: "htAKSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCranberryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKSShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCranberryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCranberryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
