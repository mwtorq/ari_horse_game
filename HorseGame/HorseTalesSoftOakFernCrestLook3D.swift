import SceneKit
import UIKit

/// Soft HT SoftOakFernCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOakFernCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQxaBlooms(on: root)
        addQxaStems(on: root)
        addQxaLeaves(on: root)
        addQxaBees(on: root)
        addQxaDew(on: root)
        addQxaGrass(on: root)
        addQxaButterfly(on: root)
        addQxaStone(on: root)
        addQxaSoil(on: root)
        addQxaCloth(on: root)
        addQxaBase(on: root)
        addQxaShadow(on: root)
        polishSoftOakFernCrestMaterials(on: root)
    }

    private static func addQxaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQxaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQxaBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softOakFernCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQxaStems(on root: SCNNode) {
        if root.childNode(withName: "htQxaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQxaStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softOakFernCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQxaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQxaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQxaLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softOakFernCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQxaBees(on root: SCNNode) {
        if root.childNode(withName: "htQxaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQxaBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softOakFernCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQxaDew(on root: SCNNode) {
        if root.childNode(withName: "htQxaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQxaDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softOakFernCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQxaGrass(on root: SCNNode) {
        if root.childNode(withName: "htQxaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQxaGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softOakFernCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQxaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQxaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQxaButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softOakFernCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQxaStone(on root: SCNNode) {
        if root.childNode(withName: "htQxaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQxaStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softOakFernCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQxaSoil(on root: SCNNode) {
        if root.childNode(withName: "htQxaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQxaSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOakFernCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQxaCloth(on root: SCNNode) {
        if root.childNode(withName: "htQxaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQxaCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOakFernCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQxaBase(on root: SCNNode) {
        if root.childNode(withName: "htQxaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQxaBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOakFernCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQxaShadow(on root: SCNNode) {
        if root.childNode(withName: "htQxaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQxaShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOakFernCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOakFernCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
