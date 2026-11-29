import SceneKit
import UIKit

/// Soft HT SoftManzanoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManzanoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMnzBlooms(on: root)
        addMnzStems(on: root)
        addMnzLeaves(on: root)
        addMnzBees(on: root)
        addMnzDew(on: root)
        addMnzGrass(on: root)
        addMnzButterfly(on: root)
        addMnzStone(on: root)
        addMnzSoil(on: root)
        addMnzCloth(on: root)
        addMnzBase(on: root)
        addMnzShadow(on: root)
        polishSoftManzanoCrestMaterials(on: root)
    }

    private static func addMnzBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMnzBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnzBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softManzanoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMnzStems(on root: SCNNode) {
        if root.childNode(withName: "htMnzStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnzStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softManzanoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMnzLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMnzLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnzLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softManzanoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMnzBees(on root: SCNNode) {
        if root.childNode(withName: "htMnzBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnzBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softManzanoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMnzDew(on root: SCNNode) {
        if root.childNode(withName: "htMnzDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnzDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softManzanoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMnzGrass(on root: SCNNode) {
        if root.childNode(withName: "htMnzGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnzGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softManzanoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMnzButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMnzButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnzButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softManzanoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMnzStone(on root: SCNNode) {
        if root.childNode(withName: "htMnzStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnzStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softManzanoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMnzSoil(on root: SCNNode) {
        if root.childNode(withName: "htMnzSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnzSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softManzanoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMnzCloth(on root: SCNNode) {
        if root.childNode(withName: "htMnzCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnzCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softManzanoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMnzBase(on root: SCNNode) {
        if root.childNode(withName: "htMnzBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnzBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softManzanoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMnzShadow(on root: SCNNode) {
        if root.childNode(withName: "htMnzShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnzShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softManzanoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManzanoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
