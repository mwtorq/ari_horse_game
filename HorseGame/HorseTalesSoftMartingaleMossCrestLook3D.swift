import SceneKit
import UIKit

/// Soft HT SoftMartingaleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOdwBlooms(on: root)
        addOdwStems(on: root)
        addOdwLeaves(on: root)
        addOdwBees(on: root)
        addOdwDew(on: root)
        addOdwGrass(on: root)
        addOdwButterfly(on: root)
        addOdwStone(on: root)
        addOdwSoil(on: root)
        addOdwCloth(on: root)
        addOdwBase(on: root)
        addOdwShadow(on: root)
        polishSoftMartingaleMossCrestMaterials(on: root)
    }

    private static func addOdwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOdwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOdwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOdwStems(on root: SCNNode) {
        if root.childNode(withName: "htOdwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOdwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOdwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOdwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOdwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOdwBees(on root: SCNNode) {
        if root.childNode(withName: "htOdwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOdwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOdwDew(on root: SCNNode) {
        if root.childNode(withName: "htOdwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOdwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOdwGrass(on root: SCNNode) {
        if root.childNode(withName: "htOdwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOdwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOdwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOdwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOdwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOdwStone(on root: SCNNode) {
        if root.childNode(withName: "htOdwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOdwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOdwSoil(on root: SCNNode) {
        if root.childNode(withName: "htOdwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOdwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMartingaleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOdwCloth(on root: SCNNode) {
        if root.childNode(withName: "htOdwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOdwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMartingaleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOdwBase(on root: SCNNode) {
        if root.childNode(withName: "htOdwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOdwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMartingaleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOdwShadow(on root: SCNNode) {
        if root.childNode(withName: "htOdwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOdwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMartingaleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
