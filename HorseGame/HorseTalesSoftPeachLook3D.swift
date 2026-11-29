import SceneKit
import UIKit

/// Soft HT SoftPeach accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeachLook3D {

    static func applyAll(on root: SCNNode) {
        addSphBlooms(on: root)
        addSphStems(on: root)
        addSphLeaves(on: root)
        addSphBees(on: root)
        addSphDew(on: root)
        addSphGrass(on: root)
        addSphButterfly(on: root)
        addSphStone(on: root)
        addSphSoil(on: root)
        addSphCloth(on: root)
        addSphBase(on: root)
        addSphShadow(on: root)
        polishSoftPeachMaterials(on: root)
    }

    private static func addSphBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSphBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSphBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeachBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSphStems(on root: SCNNode) {
        if root.childNode(withName: "htSphStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSphStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeachStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSphLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSphLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSphLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeachLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSphBees(on root: SCNNode) {
        if root.childNode(withName: "htSphBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSphBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeachBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSphDew(on root: SCNNode) {
        if root.childNode(withName: "htSphDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSphDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeachDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSphGrass(on root: SCNNode) {
        if root.childNode(withName: "htSphGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSphGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeachGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSphButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSphButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSphButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeachButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSphStone(on root: SCNNode) {
        if root.childNode(withName: "htSphStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSphStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeachStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSphSoil(on root: SCNNode) {
        if root.childNode(withName: "htSphSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSphSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeachSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSphCloth(on root: SCNNode) {
        if root.childNode(withName: "htSphCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSphCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeachCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSphBase(on root: SCNNode) {
        if root.childNode(withName: "htSphBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSphBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeachBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSphShadow(on root: SCNNode) {
        if root.childNode(withName: "htSphShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSphShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeachShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeachMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
