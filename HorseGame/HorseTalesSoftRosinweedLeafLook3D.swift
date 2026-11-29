import SceneKit
import UIKit

/// Soft HT SoftRosinweedLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosinweedLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addRwlBlooms(on: root)
        addRwlStems(on: root)
        addRwlLeaves(on: root)
        addRwlBees(on: root)
        addRwlDew(on: root)
        addRwlGrass(on: root)
        addRwlButterfly(on: root)
        addRwlStone(on: root)
        addRwlSoil(on: root)
        addRwlCloth(on: root)
        addRwlBase(on: root)
        addRwlShadow(on: root)
        polishSoftRosinweedLeafMaterials(on: root)
    }

    private static func addRwlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRwlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwlBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosinweedLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwlStems(on root: SCNNode) {
        if root.childNode(withName: "htRwlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwlStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosinweedLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRwlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRwlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwlLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosinweedLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.44)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRwlBees(on root: SCNNode) {
        if root.childNode(withName: "htRwlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwlBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosinweedLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.59)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwlDew(on root: SCNNode) {
        if root.childNode(withName: "htRwlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwlDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosinweedLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.54)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRwlGrass(on root: SCNNode) {
        if root.childNode(withName: "htRwlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwlGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosinweedLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.39)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRwlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRwlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwlButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosinweedLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwlStone(on root: SCNNode) {
        if root.childNode(withName: "htRwlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwlStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosinweedLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.64)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRwlSoil(on root: SCNNode) {
        if root.childNode(withName: "htRwlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwlSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosinweedLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRwlCloth(on root: SCNNode) {
        if root.childNode(withName: "htRwlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwlCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosinweedLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRwlBase(on root: SCNNode) {
        if root.childNode(withName: "htRwlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwlBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosinweedLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRwlShadow(on root: SCNNode) {
        if root.childNode(withName: "htRwlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwlShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosinweedLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosinweedLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
