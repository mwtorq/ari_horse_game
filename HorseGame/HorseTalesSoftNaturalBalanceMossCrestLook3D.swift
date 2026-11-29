import SceneKit
import UIKit

/// Soft HT SoftNaturalBalanceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNaturalBalanceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHJBlooms(on: root)
        addCHJStems(on: root)
        addCHJLeaves(on: root)
        addCHJBees(on: root)
        addCHJDew(on: root)
        addCHJGrass(on: root)
        addCHJButterfly(on: root)
        addCHJStone(on: root)
        addCHJSoil(on: root)
        addCHJCloth(on: root)
        addCHJBase(on: root)
        addCHJShadow(on: root)
        polishSoftNaturalBalanceMossCrestMaterials(on: root)
    }

    private static func addCHJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHJBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softNaturalBalanceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHJStems(on root: SCNNode) {
        if root.childNode(withName: "htCHJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHJStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softNaturalBalanceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHJLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softNaturalBalanceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHJBees(on root: SCNNode) {
        if root.childNode(withName: "htCHJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHJBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softNaturalBalanceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHJDew(on root: SCNNode) {
        if root.childNode(withName: "htCHJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHJDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softNaturalBalanceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHJGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softNaturalBalanceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHJButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softNaturalBalanceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHJStone(on root: SCNNode) {
        if root.childNode(withName: "htCHJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHJStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softNaturalBalanceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHJSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNaturalBalanceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHJCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNaturalBalanceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHJBase(on root: SCNNode) {
        if root.childNode(withName: "htCHJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHJBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNaturalBalanceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHJShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNaturalBalanceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNaturalBalanceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
