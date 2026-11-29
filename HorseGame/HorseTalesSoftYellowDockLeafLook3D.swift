import SceneKit
import UIKit

/// Soft HT SoftYellowDockLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYellowDockLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addYdlBlooms(on: root)
        addYdlStems(on: root)
        addYdlLeaves(on: root)
        addYdlBees(on: root)
        addYdlDew(on: root)
        addYdlGrass(on: root)
        addYdlButterfly(on: root)
        addYdlStone(on: root)
        addYdlSoil(on: root)
        addYdlCloth(on: root)
        addYdlBase(on: root)
        addYdlShadow(on: root)
        polishSoftYellowDockLeafMaterials(on: root)
    }

    private static func addYdlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYdlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdlBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softYellowDockLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYdlStems(on root: SCNNode) {
        if root.childNode(withName: "htYdlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdlStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softYellowDockLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYdlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYdlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdlLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softYellowDockLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYdlBees(on root: SCNNode) {
        if root.childNode(withName: "htYdlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdlBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softYellowDockLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYdlDew(on root: SCNNode) {
        if root.childNode(withName: "htYdlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdlDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softYellowDockLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYdlGrass(on root: SCNNode) {
        if root.childNode(withName: "htYdlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdlGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softYellowDockLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYdlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYdlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdlButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softYellowDockLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYdlStone(on root: SCNNode) {
        if root.childNode(withName: "htYdlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdlStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softYellowDockLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYdlSoil(on root: SCNNode) {
        if root.childNode(withName: "htYdlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdlSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softYellowDockLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYdlCloth(on root: SCNNode) {
        if root.childNode(withName: "htYdlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdlCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softYellowDockLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYdlBase(on root: SCNNode) {
        if root.childNode(withName: "htYdlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdlBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softYellowDockLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYdlShadow(on root: SCNNode) {
        if root.childNode(withName: "htYdlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdlShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softYellowDockLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYellowDockLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
