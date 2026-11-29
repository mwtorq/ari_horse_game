import SceneKit
import UIKit

/// Soft HT SoftKnotweedLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKnotweedLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addKwlBlooms(on: root)
        addKwlStems(on: root)
        addKwlLeaves(on: root)
        addKwlBees(on: root)
        addKwlDew(on: root)
        addKwlGrass(on: root)
        addKwlButterfly(on: root)
        addKwlStone(on: root)
        addKwlSoil(on: root)
        addKwlCloth(on: root)
        addKwlBase(on: root)
        addKwlShadow(on: root)
        polishSoftKnotweedLeafMaterials(on: root)
    }

    private static func addKwlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKwlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwlBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softKnotweedLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKwlStems(on root: SCNNode) {
        if root.childNode(withName: "htKwlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwlStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softKnotweedLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKwlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKwlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwlLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softKnotweedLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.43)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKwlBees(on root: SCNNode) {
        if root.childNode(withName: "htKwlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwlBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softKnotweedLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.58)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKwlDew(on root: SCNNode) {
        if root.childNode(withName: "htKwlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwlDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softKnotweedLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.53)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKwlGrass(on root: SCNNode) {
        if root.childNode(withName: "htKwlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwlGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softKnotweedLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.38)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKwlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKwlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwlButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softKnotweedLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKwlStone(on root: SCNNode) {
        if root.childNode(withName: "htKwlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwlStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softKnotweedLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.63)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKwlSoil(on root: SCNNode) {
        if root.childNode(withName: "htKwlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwlSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKnotweedLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKwlCloth(on root: SCNNode) {
        if root.childNode(withName: "htKwlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwlCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKnotweedLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKwlBase(on root: SCNNode) {
        if root.childNode(withName: "htKwlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwlBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKnotweedLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKwlShadow(on root: SCNNode) {
        if root.childNode(withName: "htKwlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwlShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKnotweedLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKnotweedLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
