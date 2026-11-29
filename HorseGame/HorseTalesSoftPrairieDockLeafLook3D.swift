import SceneKit
import UIKit

/// Soft HT SoftPrairieDockLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieDockLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addPdlBlooms(on: root)
        addPdlStems(on: root)
        addPdlLeaves(on: root)
        addPdlBees(on: root)
        addPdlDew(on: root)
        addPdlGrass(on: root)
        addPdlButterfly(on: root)
        addPdlStone(on: root)
        addPdlSoil(on: root)
        addPdlCloth(on: root)
        addPdlBase(on: root)
        addPdlShadow(on: root)
        polishSoftPrairieDockLeafMaterials(on: root)
    }

    private static func addPdlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPdlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdlBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieDockLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdlStems(on root: SCNNode) {
        if root.childNode(withName: "htPdlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdlStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieDockLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPdlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPdlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdlLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieDockLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.54)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPdlBees(on root: SCNNode) {
        if root.childNode(withName: "htPdlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdlBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieDockLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdlDew(on root: SCNNode) {
        if root.childNode(withName: "htPdlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdlDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieDockLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.64)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPdlGrass(on root: SCNNode) {
        if root.childNode(withName: "htPdlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdlGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieDockLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.49)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPdlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPdlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdlButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieDockLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.74)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdlStone(on root: SCNNode) {
        if root.childNode(withName: "htPdlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdlStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieDockLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.74)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPdlSoil(on root: SCNNode) {
        if root.childNode(withName: "htPdlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdlSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieDockLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPdlCloth(on root: SCNNode) {
        if root.childNode(withName: "htPdlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdlCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieDockLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPdlBase(on root: SCNNode) {
        if root.childNode(withName: "htPdlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdlBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieDockLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPdlShadow(on root: SCNNode) {
        if root.childNode(withName: "htPdlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdlShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieDockLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieDockLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
