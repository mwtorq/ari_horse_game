import SceneKit
import UIKit

/// Soft HT SoftKeyholeGateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKeyholeGateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZJBlooms(on: root)
        addAZJStems(on: root)
        addAZJLeaves(on: root)
        addAZJBees(on: root)
        addAZJDew(on: root)
        addAZJGrass(on: root)
        addAZJButterfly(on: root)
        addAZJStone(on: root)
        addAZJSoil(on: root)
        addAZJCloth(on: root)
        addAZJBase(on: root)
        addAZJShadow(on: root)
        polishSoftKeyholeGateMossCrestMaterials(on: root)
    }

    private static func addAZJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softKeyholeGateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZJStems(on root: SCNNode) {
        if root.childNode(withName: "htAZJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softKeyholeGateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softKeyholeGateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZJBees(on root: SCNNode) {
        if root.childNode(withName: "htAZJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softKeyholeGateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZJDew(on root: SCNNode) {
        if root.childNode(withName: "htAZJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softKeyholeGateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZJGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softKeyholeGateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softKeyholeGateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZJStone(on root: SCNNode) {
        if root.childNode(withName: "htAZJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softKeyholeGateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZJSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKeyholeGateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZJCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKeyholeGateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZJBase(on root: SCNNode) {
        if root.childNode(withName: "htAZJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKeyholeGateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZJShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKeyholeGateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKeyholeGateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
