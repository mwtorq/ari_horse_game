import SceneKit
import UIKit

/// Soft HT SoftInkCapCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkCapCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addInlBlooms(on: root)
        addInlStems(on: root)
        addInlLeaves(on: root)
        addInlBees(on: root)
        addInlDew(on: root)
        addInlGrass(on: root)
        addInlButterfly(on: root)
        addInlStone(on: root)
        addInlSoil(on: root)
        addInlCloth(on: root)
        addInlBase(on: root)
        addInlShadow(on: root)
        polishSoftInkCapCrestMaterials(on: root)
    }

    private static func addInlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htInlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInlBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkCapCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addInlStems(on root: SCNNode) {
        if root.childNode(withName: "htInlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInlStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkCapCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addInlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htInlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInlLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkCapCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addInlBees(on root: SCNNode) {
        if root.childNode(withName: "htInlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInlBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkCapCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addInlDew(on root: SCNNode) {
        if root.childNode(withName: "htInlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInlDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkCapCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addInlGrass(on root: SCNNode) {
        if root.childNode(withName: "htInlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInlGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkCapCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addInlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htInlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInlButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkCapCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addInlStone(on root: SCNNode) {
        if root.childNode(withName: "htInlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInlStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkCapCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addInlSoil(on root: SCNNode) {
        if root.childNode(withName: "htInlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInlSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInkCapCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addInlCloth(on root: SCNNode) {
        if root.childNode(withName: "htInlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInlCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInkCapCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addInlBase(on root: SCNNode) {
        if root.childNode(withName: "htInlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInlBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInkCapCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addInlShadow(on root: SCNNode) {
        if root.childNode(withName: "htInlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInlShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInkCapCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkCapCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
