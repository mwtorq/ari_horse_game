import SceneKit
import UIKit

/// Soft HT SoftPurpleCone accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPurpleConeLook3D {

    static func applyAll(on root: SCNNode) {
        addPvcBlooms(on: root)
        addPvcStems(on: root)
        addPvcLeaves(on: root)
        addPvcBees(on: root)
        addPvcDew(on: root)
        addPvcGrass(on: root)
        addPvcButterfly(on: root)
        addPvcStone(on: root)
        addPvcSoil(on: root)
        addPvcCloth(on: root)
        addPvcBase(on: root)
        addPvcShadow(on: root)
        polishSoftPurpleConeMaterials(on: root)
    }

    private static func addPvcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPvcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPurpleConeBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPvcStems(on root: SCNNode) {
        if root.childNode(withName: "htPvcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPurpleConeStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPvcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPvcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPurpleConeLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPvcBees(on root: SCNNode) {
        if root.childNode(withName: "htPvcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPurpleConeBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPvcDew(on root: SCNNode) {
        if root.childNode(withName: "htPvcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPurpleConeDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPvcGrass(on root: SCNNode) {
        if root.childNode(withName: "htPvcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPurpleConeGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPvcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPvcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPurpleConeButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPvcStone(on root: SCNNode) {
        if root.childNode(withName: "htPvcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPurpleConeStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPvcSoil(on root: SCNNode) {
        if root.childNode(withName: "htPvcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPurpleConeSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPvcCloth(on root: SCNNode) {
        if root.childNode(withName: "htPvcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPurpleConeCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPvcBase(on root: SCNNode) {
        if root.childNode(withName: "htPvcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPurpleConeBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPvcShadow(on root: SCNNode) {
        if root.childNode(withName: "htPvcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPurpleConeShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPurpleConeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
