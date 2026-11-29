import SceneKit
import UIKit

/// Soft HT SoftSmoothAsterLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSmoothAsterLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addSaaBlooms(on: root)
        addSaaStems(on: root)
        addSaaLeaves(on: root)
        addSaaBees(on: root)
        addSaaDew(on: root)
        addSaaGrass(on: root)
        addSaaButterfly(on: root)
        addSaaStone(on: root)
        addSaaSoil(on: root)
        addSaaCloth(on: root)
        addSaaBase(on: root)
        addSaaShadow(on: root)
        polishSoftSmoothAsterLeafMaterials(on: root)
    }

    private static func addSaaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSaaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaaBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSmoothAsterLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSaaStems(on root: SCNNode) {
        if root.childNode(withName: "htSaaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaaStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSmoothAsterLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSaaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSaaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaaLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSmoothAsterLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.49)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSaaBees(on root: SCNNode) {
        if root.childNode(withName: "htSaaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaaBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSmoothAsterLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSaaDew(on root: SCNNode) {
        if root.childNode(withName: "htSaaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaaDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSmoothAsterLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.59)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSaaGrass(on root: SCNNode) {
        if root.childNode(withName: "htSaaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaaGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSmoothAsterLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.44)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSaaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSaaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaaButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSmoothAsterLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSaaStone(on root: SCNNode) {
        if root.childNode(withName: "htSaaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaaStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSmoothAsterLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.69)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSaaSoil(on root: SCNNode) {
        if root.childNode(withName: "htSaaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaaSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSmoothAsterLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSaaCloth(on root: SCNNode) {
        if root.childNode(withName: "htSaaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaaCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSmoothAsterLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSaaBase(on root: SCNNode) {
        if root.childNode(withName: "htSaaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaaBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSmoothAsterLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSaaShadow(on root: SCNNode) {
        if root.childNode(withName: "htSaaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaaShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSmoothAsterLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSmoothAsterLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
