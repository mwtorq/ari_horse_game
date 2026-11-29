import SceneKit
import UIKit

/// Soft HT SoftYarrowLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYarrowLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addYwlBlooms(on: root)
        addYwlStems(on: root)
        addYwlLeaves(on: root)
        addYwlBees(on: root)
        addYwlDew(on: root)
        addYwlGrass(on: root)
        addYwlButterfly(on: root)
        addYwlStone(on: root)
        addYwlSoil(on: root)
        addYwlCloth(on: root)
        addYwlBase(on: root)
        addYwlShadow(on: root)
        polishSoftYarrowLeafMaterials(on: root)
    }

    private static func addYwlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYwlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softYarrowLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYwlStems(on root: SCNNode) {
        if root.childNode(withName: "htYwlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softYarrowLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYwlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYwlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softYarrowLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.49)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYwlBees(on root: SCNNode) {
        if root.childNode(withName: "htYwlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softYarrowLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYwlDew(on root: SCNNode) {
        if root.childNode(withName: "htYwlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softYarrowLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.59)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYwlGrass(on root: SCNNode) {
        if root.childNode(withName: "htYwlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softYarrowLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.44)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYwlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYwlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softYarrowLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYwlStone(on root: SCNNode) {
        if root.childNode(withName: "htYwlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softYarrowLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.69)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYwlSoil(on root: SCNNode) {
        if root.childNode(withName: "htYwlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYarrowLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYwlCloth(on root: SCNNode) {
        if root.childNode(withName: "htYwlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYarrowLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYwlBase(on root: SCNNode) {
        if root.childNode(withName: "htYwlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYarrowLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYwlShadow(on root: SCNNode) {
        if root.childNode(withName: "htYwlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYarrowLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYarrowLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
