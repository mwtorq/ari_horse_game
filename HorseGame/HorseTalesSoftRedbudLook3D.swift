import SceneKit
import UIKit

/// Soft HT SoftRedbud accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRedbudLook3D {

    static func applyAll(on root: SCNNode) {
        addSrbBlooms(on: root)
        addSrbStems(on: root)
        addSrbLeaves(on: root)
        addSrbBees(on: root)
        addSrbDew(on: root)
        addSrbGrass(on: root)
        addSrbButterfly(on: root)
        addSrbStone(on: root)
        addSrbSoil(on: root)
        addSrbCloth(on: root)
        addSrbBase(on: root)
        addSrbShadow(on: root)
        polishSoftRedbudMaterials(on: root)
    }

    private static func addSrbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSrbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrbBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRedbudBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrbStems(on root: SCNNode) {
        if root.childNode(withName: "htSrbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrbStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRedbudStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSrbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSrbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrbLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRedbudLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSrbBees(on root: SCNNode) {
        if root.childNode(withName: "htSrbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrbBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRedbudBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrbDew(on root: SCNNode) {
        if root.childNode(withName: "htSrbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrbDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRedbudDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSrbGrass(on root: SCNNode) {
        if root.childNode(withName: "htSrbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrbGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRedbudGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSrbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSrbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrbButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRedbudButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrbStone(on root: SCNNode) {
        if root.childNode(withName: "htSrbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrbStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRedbudStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSrbSoil(on root: SCNNode) {
        if root.childNode(withName: "htSrbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrbSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRedbudSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrbCloth(on root: SCNNode) {
        if root.childNode(withName: "htSrbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrbCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRedbudCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrbBase(on root: SCNNode) {
        if root.childNode(withName: "htSrbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrbBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRedbudBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrbShadow(on root: SCNNode) {
        if root.childNode(withName: "htSrbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrbShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRedbudShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRedbudMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
