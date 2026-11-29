import SceneKit
import UIKit

/// Soft HT SoftBlazingLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlazingLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addBzlBlooms(on: root)
        addBzlStems(on: root)
        addBzlLeaves(on: root)
        addBzlBees(on: root)
        addBzlDew(on: root)
        addBzlGrass(on: root)
        addBzlButterfly(on: root)
        addBzlStone(on: root)
        addBzlSoil(on: root)
        addBzlCloth(on: root)
        addBzlBase(on: root)
        addBzlShadow(on: root)
        polishSoftBlazingLeafMaterials(on: root)
    }

    private static func addBzlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBzlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzlBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlazingLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBzlStems(on root: SCNNode) {
        if root.childNode(withName: "htBzlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzlStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlazingLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBzlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBzlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzlLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlazingLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.52)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBzlBees(on root: SCNNode) {
        if root.childNode(withName: "htBzlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzlBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlazingLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBzlDew(on root: SCNNode) {
        if root.childNode(withName: "htBzlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzlDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlazingLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.62)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBzlGrass(on root: SCNNode) {
        if root.childNode(withName: "htBzlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzlGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlazingLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.47)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBzlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBzlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzlButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlazingLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBzlStone(on root: SCNNode) {
        if root.childNode(withName: "htBzlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzlStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlazingLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.72)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBzlSoil(on root: SCNNode) {
        if root.childNode(withName: "htBzlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzlSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlazingLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBzlCloth(on root: SCNNode) {
        if root.childNode(withName: "htBzlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzlCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlazingLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBzlBase(on root: SCNNode) {
        if root.childNode(withName: "htBzlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzlBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlazingLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBzlShadow(on root: SCNNode) {
        if root.childNode(withName: "htBzlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzlShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlazingLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlazingLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
