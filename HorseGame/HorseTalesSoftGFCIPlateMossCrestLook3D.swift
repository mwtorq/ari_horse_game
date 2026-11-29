import SceneKit
import UIKit

/// Soft HT SoftGFCIPlateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGFCIPlateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEAZBlooms(on: root)
        addEAZStems(on: root)
        addEAZLeaves(on: root)
        addEAZBees(on: root)
        addEAZDew(on: root)
        addEAZGrass(on: root)
        addEAZButterfly(on: root)
        addEAZStone(on: root)
        addEAZSoil(on: root)
        addEAZCloth(on: root)
        addEAZBase(on: root)
        addEAZShadow(on: root)
        polishSoftGFCIPlateMossCrestMaterials(on: root)
    }

    private static func addEAZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEAZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softGFCIPlateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAZStems(on root: SCNNode) {
        if root.childNode(withName: "htEAZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softGFCIPlateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEAZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softGFCIPlateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEAZBees(on root: SCNNode) {
        if root.childNode(withName: "htEAZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softGFCIPlateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAZDew(on root: SCNNode) {
        if root.childNode(withName: "htEAZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softGFCIPlateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEAZGrass(on root: SCNNode) {
        if root.childNode(withName: "htEAZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softGFCIPlateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEAZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEAZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softGFCIPlateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAZStone(on root: SCNNode) {
        if root.childNode(withName: "htEAZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softGFCIPlateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAZSoil(on root: SCNNode) {
        if root.childNode(withName: "htEAZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGFCIPlateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAZCloth(on root: SCNNode) {
        if root.childNode(withName: "htEAZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGFCIPlateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAZBase(on root: SCNNode) {
        if root.childNode(withName: "htEAZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGFCIPlateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAZShadow(on root: SCNNode) {
        if root.childNode(withName: "htEAZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGFCIPlateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGFCIPlateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
