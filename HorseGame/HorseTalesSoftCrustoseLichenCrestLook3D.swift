import SceneKit
import UIKit

/// Soft HT SoftCrustoseLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrustoseLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQewBlooms(on: root)
        addQewStems(on: root)
        addQewLeaves(on: root)
        addQewBees(on: root)
        addQewDew(on: root)
        addQewGrass(on: root)
        addQewButterfly(on: root)
        addQewStone(on: root)
        addQewSoil(on: root)
        addQewCloth(on: root)
        addQewBase(on: root)
        addQewShadow(on: root)
        polishSoftCrustoseLichenCrestMaterials(on: root)
    }

    private static func addQewBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQewBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQewBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrustoseLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQewStems(on root: SCNNode) {
        if root.childNode(withName: "htQewStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQewStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrustoseLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQewLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQewLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQewLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrustoseLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQewBees(on root: SCNNode) {
        if root.childNode(withName: "htQewBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQewBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrustoseLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQewDew(on root: SCNNode) {
        if root.childNode(withName: "htQewDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQewDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrustoseLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQewGrass(on root: SCNNode) {
        if root.childNode(withName: "htQewGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQewGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrustoseLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQewButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQewButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQewButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrustoseLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQewStone(on root: SCNNode) {
        if root.childNode(withName: "htQewStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQewStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrustoseLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQewSoil(on root: SCNNode) {
        if root.childNode(withName: "htQewSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQewSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrustoseLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQewCloth(on root: SCNNode) {
        if root.childNode(withName: "htQewCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQewCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrustoseLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQewBase(on root: SCNNode) {
        if root.childNode(withName: "htQewBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQewBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrustoseLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQewShadow(on root: SCNNode) {
        if root.childNode(withName: "htQewShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQewShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrustoseLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrustoseLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
