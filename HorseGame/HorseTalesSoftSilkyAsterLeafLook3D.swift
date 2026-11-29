import SceneKit
import UIKit

/// Soft HT SoftSilkyAsterLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSilkyAsterLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addSyfBlooms(on: root)
        addSyfStems(on: root)
        addSyfLeaves(on: root)
        addSyfBees(on: root)
        addSyfDew(on: root)
        addSyfGrass(on: root)
        addSyfButterfly(on: root)
        addSyfStone(on: root)
        addSyfSoil(on: root)
        addSyfCloth(on: root)
        addSyfBase(on: root)
        addSyfShadow(on: root)
        polishSoftSilkyAsterLeafMaterials(on: root)
    }

    private static func addSyfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSyfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyfBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSilkyAsterLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSyfStems(on root: SCNNode) {
        if root.childNode(withName: "htSyfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyfStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSilkyAsterLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSyfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSyfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyfLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSilkyAsterLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.52)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSyfBees(on root: SCNNode) {
        if root.childNode(withName: "htSyfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyfBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSilkyAsterLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSyfDew(on root: SCNNode) {
        if root.childNode(withName: "htSyfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyfDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSilkyAsterLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.62)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSyfGrass(on root: SCNNode) {
        if root.childNode(withName: "htSyfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyfGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSilkyAsterLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.47)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSyfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSyfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyfButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSilkyAsterLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSyfStone(on root: SCNNode) {
        if root.childNode(withName: "htSyfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyfStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSilkyAsterLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.72)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSyfSoil(on root: SCNNode) {
        if root.childNode(withName: "htSyfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyfSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSilkyAsterLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSyfCloth(on root: SCNNode) {
        if root.childNode(withName: "htSyfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyfCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSilkyAsterLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSyfBase(on root: SCNNode) {
        if root.childNode(withName: "htSyfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyfBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSilkyAsterLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSyfShadow(on root: SCNNode) {
        if root.childNode(withName: "htSyfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyfShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSilkyAsterLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSilkyAsterLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
