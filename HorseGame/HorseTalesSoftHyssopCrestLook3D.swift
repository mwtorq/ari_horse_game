import SceneKit
import UIKit

/// Soft HT SoftHyssopCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHyssopCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHytBlooms(on: root)
        addHytStems(on: root)
        addHytLeaves(on: root)
        addHytBees(on: root)
        addHytDew(on: root)
        addHytGrass(on: root)
        addHytButterfly(on: root)
        addHytStone(on: root)
        addHytSoil(on: root)
        addHytCloth(on: root)
        addHytBase(on: root)
        addHytShadow(on: root)
        polishSoftHyssopCrestMaterials(on: root)
    }

    private static func addHytBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHytBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHytBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHyssopCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHytStems(on root: SCNNode) {
        if root.childNode(withName: "htHytStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHytStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHyssopCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHytLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHytLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHytLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHyssopCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHytBees(on root: SCNNode) {
        if root.childNode(withName: "htHytBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHytBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHyssopCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHytDew(on root: SCNNode) {
        if root.childNode(withName: "htHytDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHytDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHyssopCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHytGrass(on root: SCNNode) {
        if root.childNode(withName: "htHytGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHytGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHyssopCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHytButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHytButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHytButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHyssopCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHytStone(on root: SCNNode) {
        if root.childNode(withName: "htHytStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHytStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHyssopCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHytSoil(on root: SCNNode) {
        if root.childNode(withName: "htHytSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHytSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHyssopCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHytCloth(on root: SCNNode) {
        if root.childNode(withName: "htHytCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHytCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHyssopCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHytBase(on root: SCNNode) {
        if root.childNode(withName: "htHytBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHytBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHyssopCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHytShadow(on root: SCNNode) {
        if root.childNode(withName: "htHytShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHytShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHyssopCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHyssopCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
