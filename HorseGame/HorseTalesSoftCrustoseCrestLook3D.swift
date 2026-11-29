import SceneKit
import UIKit

/// Soft HT SoftCrustoseCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrustoseCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCryBlooms(on: root)
        addCryStems(on: root)
        addCryLeaves(on: root)
        addCryBees(on: root)
        addCryDew(on: root)
        addCryGrass(on: root)
        addCryButterfly(on: root)
        addCryStone(on: root)
        addCrySoil(on: root)
        addCryCloth(on: root)
        addCryBase(on: root)
        addCryShadow(on: root)
        polishSoftCrustoseCrestMaterials(on: root)
    }

    private static func addCryBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCryBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCryBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrustoseCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCryStems(on root: SCNNode) {
        if root.childNode(withName: "htCryStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCryStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrustoseCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCryLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCryLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCryLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrustoseCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCryBees(on root: SCNNode) {
        if root.childNode(withName: "htCryBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCryBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrustoseCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCryDew(on root: SCNNode) {
        if root.childNode(withName: "htCryDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCryDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrustoseCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCryGrass(on root: SCNNode) {
        if root.childNode(withName: "htCryGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCryGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrustoseCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCryButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCryButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCryButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrustoseCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCryStone(on root: SCNNode) {
        if root.childNode(withName: "htCryStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCryStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrustoseCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrySoil(on root: SCNNode) {
        if root.childNode(withName: "htCrySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrySoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrustoseCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCryCloth(on root: SCNNode) {
        if root.childNode(withName: "htCryCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCryCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrustoseCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCryBase(on root: SCNNode) {
        if root.childNode(withName: "htCryBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCryBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrustoseCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCryShadow(on root: SCNNode) {
        if root.childNode(withName: "htCryShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCryShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrustoseCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrustoseCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
