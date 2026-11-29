import SceneKit
import UIKit

/// Soft HT SoftWalnut accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWalnutLook3D {

    static func applyAll(on root: SCNNode) {
        addSwtBlooms(on: root)
        addSwtStems(on: root)
        addSwtLeaves(on: root)
        addSwtBees(on: root)
        addSwtDew(on: root)
        addSwtGrass(on: root)
        addSwtButterfly(on: root)
        addSwtStone(on: root)
        addSwtSoil(on: root)
        addSwtCloth(on: root)
        addSwtBase(on: root)
        addSwtShadow(on: root)
        polishSoftWalnutMaterials(on: root)
    }

    private static func addSwtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSwtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwtBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWalnutBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwtStems(on root: SCNNode) {
        if root.childNode(withName: "htSwtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwtStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWalnutStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSwtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwtLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWalnutLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSwtBees(on root: SCNNode) {
        if root.childNode(withName: "htSwtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwtBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWalnutBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwtDew(on root: SCNNode) {
        if root.childNode(withName: "htSwtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwtDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWalnutDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSwtGrass(on root: SCNNode) {
        if root.childNode(withName: "htSwtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwtGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWalnutGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSwtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSwtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwtButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWalnutButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwtStone(on root: SCNNode) {
        if root.childNode(withName: "htSwtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwtStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWalnutStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwtSoil(on root: SCNNode) {
        if root.childNode(withName: "htSwtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwtSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWalnutSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwtCloth(on root: SCNNode) {
        if root.childNode(withName: "htSwtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwtCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWalnutCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwtBase(on root: SCNNode) {
        if root.childNode(withName: "htSwtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwtBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWalnutBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwtShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwtShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWalnutShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWalnutMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
