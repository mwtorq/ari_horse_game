import SceneKit
import UIKit

/// Soft HT SoftNiormaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNiormaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHgwBlooms(on: root)
        addHgwStems(on: root)
        addHgwLeaves(on: root)
        addHgwBees(on: root)
        addHgwDew(on: root)
        addHgwGrass(on: root)
        addHgwButterfly(on: root)
        addHgwStone(on: root)
        addHgwSoil(on: root)
        addHgwCloth(on: root)
        addHgwBase(on: root)
        addHgwShadow(on: root)
        polishSoftNiormaCrestMaterials(on: root)
    }

    private static func addHgwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHgwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNiormaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHgwStems(on root: SCNNode) {
        if root.childNode(withName: "htHgwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNiormaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHgwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHgwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNiormaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHgwBees(on root: SCNNode) {
        if root.childNode(withName: "htHgwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNiormaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHgwDew(on root: SCNNode) {
        if root.childNode(withName: "htHgwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNiormaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHgwGrass(on root: SCNNode) {
        if root.childNode(withName: "htHgwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNiormaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHgwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHgwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNiormaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHgwStone(on root: SCNNode) {
        if root.childNode(withName: "htHgwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNiormaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHgwSoil(on root: SCNNode) {
        if root.childNode(withName: "htHgwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNiormaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHgwCloth(on root: SCNNode) {
        if root.childNode(withName: "htHgwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNiormaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHgwBase(on root: SCNNode) {
        if root.childNode(withName: "htHgwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNiormaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHgwShadow(on root: SCNNode) {
        if root.childNode(withName: "htHgwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNiormaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNiormaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
