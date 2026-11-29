import SceneKit
import UIKit

/// Soft HT SoftPurpleConeBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPurpleConeBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addPcbBlooms(on: root)
        addPcbStems(on: root)
        addPcbLeaves(on: root)
        addPcbBees(on: root)
        addPcbDew(on: root)
        addPcbGrass(on: root)
        addPcbButterfly(on: root)
        addPcbStone(on: root)
        addPcbSoil(on: root)
        addPcbCloth(on: root)
        addPcbBase(on: root)
        addPcbShadow(on: root)
        polishSoftPurpleConeBloomMaterials(on: root)
    }

    private static func addPcbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPcbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPurpleConeBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPcbStems(on root: SCNNode) {
        if root.childNode(withName: "htPcbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPurpleConeBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPcbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPcbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPurpleConeBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPcbBees(on root: SCNNode) {
        if root.childNode(withName: "htPcbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPurpleConeBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.70)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPcbDew(on root: SCNNode) {
        if root.childNode(withName: "htPcbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPurpleConeBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPcbGrass(on root: SCNNode) {
        if root.childNode(withName: "htPcbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPurpleConeBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.50)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPcbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPcbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPurpleConeBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPcbStone(on root: SCNNode) {
        if root.childNode(withName: "htPcbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPurpleConeBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPcbSoil(on root: SCNNode) {
        if root.childNode(withName: "htPcbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPurpleConeBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPcbCloth(on root: SCNNode) {
        if root.childNode(withName: "htPcbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPurpleConeBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPcbBase(on root: SCNNode) {
        if root.childNode(withName: "htPcbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPurpleConeBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPcbShadow(on root: SCNNode) {
        if root.childNode(withName: "htPcbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPurpleConeBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPurpleConeBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
