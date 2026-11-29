import SceneKit
import UIKit

/// Soft HT SoftRosinweedBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosinweedBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addRwbBlooms(on: root)
        addRwbStems(on: root)
        addRwbLeaves(on: root)
        addRwbBees(on: root)
        addRwbDew(on: root)
        addRwbGrass(on: root)
        addRwbButterfly(on: root)
        addRwbStone(on: root)
        addRwbSoil(on: root)
        addRwbCloth(on: root)
        addRwbBase(on: root)
        addRwbShadow(on: root)
        polishSoftRosinweedBloomMaterials(on: root)
    }

    private static func addRwbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRwbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosinweedBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwbStems(on root: SCNNode) {
        if root.childNode(withName: "htRwbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosinweedBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRwbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRwbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosinweedBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.54)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRwbBees(on root: SCNNode) {
        if root.childNode(withName: "htRwbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosinweedBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwbDew(on root: SCNNode) {
        if root.childNode(withName: "htRwbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosinweedBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.64)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRwbGrass(on root: SCNNode) {
        if root.childNode(withName: "htRwbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosinweedBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.49)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRwbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRwbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosinweedBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.74)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwbStone(on root: SCNNode) {
        if root.childNode(withName: "htRwbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosinweedBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.74)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRwbSoil(on root: SCNNode) {
        if root.childNode(withName: "htRwbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosinweedBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRwbCloth(on root: SCNNode) {
        if root.childNode(withName: "htRwbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosinweedBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRwbBase(on root: SCNNode) {
        if root.childNode(withName: "htRwbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosinweedBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRwbShadow(on root: SCNNode) {
        if root.childNode(withName: "htRwbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosinweedBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosinweedBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
