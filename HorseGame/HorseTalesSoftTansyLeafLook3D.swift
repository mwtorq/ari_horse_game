import SceneKit
import UIKit

/// Soft HT SoftTansyLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTansyLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addTnlBlooms(on: root)
        addTnlStems(on: root)
        addTnlLeaves(on: root)
        addTnlBees(on: root)
        addTnlDew(on: root)
        addTnlGrass(on: root)
        addTnlButterfly(on: root)
        addTnlStone(on: root)
        addTnlSoil(on: root)
        addTnlCloth(on: root)
        addTnlBase(on: root)
        addTnlShadow(on: root)
        polishSoftTansyLeafMaterials(on: root)
    }

    private static func addTnlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTnlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnlBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTansyLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTnlStems(on root: SCNNode) {
        if root.childNode(withName: "htTnlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnlStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTansyLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTnlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTnlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnlLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTansyLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.43)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTnlBees(on root: SCNNode) {
        if root.childNode(withName: "htTnlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnlBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTansyLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.58)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTnlDew(on root: SCNNode) {
        if root.childNode(withName: "htTnlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnlDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTansyLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.53)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTnlGrass(on root: SCNNode) {
        if root.childNode(withName: "htTnlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnlGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTansyLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.38)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTnlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTnlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnlButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTansyLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTnlStone(on root: SCNNode) {
        if root.childNode(withName: "htTnlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnlStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTansyLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.63)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTnlSoil(on root: SCNNode) {
        if root.childNode(withName: "htTnlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnlSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTansyLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTnlCloth(on root: SCNNode) {
        if root.childNode(withName: "htTnlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnlCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTansyLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTnlBase(on root: SCNNode) {
        if root.childNode(withName: "htTnlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnlBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTansyLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTnlShadow(on root: SCNNode) {
        if root.childNode(withName: "htTnlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnlShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTansyLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTansyLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
