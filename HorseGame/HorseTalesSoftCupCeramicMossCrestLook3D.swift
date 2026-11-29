import SceneKit
import UIKit

/// Soft HT SoftCupCeramicMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupCeramicMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIZBlooms(on: root)
        addEIZStems(on: root)
        addEIZLeaves(on: root)
        addEIZBees(on: root)
        addEIZDew(on: root)
        addEIZGrass(on: root)
        addEIZButterfly(on: root)
        addEIZStone(on: root)
        addEIZSoil(on: root)
        addEIZCloth(on: root)
        addEIZBase(on: root)
        addEIZShadow(on: root)
        polishSoftCupCeramicMossCrestMaterials(on: root)
    }

    private static func addEIZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupCeramicMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIZStems(on root: SCNNode) {
        if root.childNode(withName: "htEIZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupCeramicMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupCeramicMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIZBees(on root: SCNNode) {
        if root.childNode(withName: "htEIZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupCeramicMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIZDew(on root: SCNNode) {
        if root.childNode(withName: "htEIZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupCeramicMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIZGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupCeramicMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupCeramicMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIZStone(on root: SCNNode) {
        if root.childNode(withName: "htEIZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupCeramicMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIZSoil(on root: SCNNode) {
        if root.childNode(withName: "htEIZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupCeramicMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIZCloth(on root: SCNNode) {
        if root.childNode(withName: "htEIZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupCeramicMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIZBase(on root: SCNNode) {
        if root.childNode(withName: "htEIZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupCeramicMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIZShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupCeramicMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupCeramicMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
