import SceneKit
import UIKit

/// Soft HT SoftEmblemTapeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemTapeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERZBlooms(on: root)
        addERZStems(on: root)
        addERZLeaves(on: root)
        addERZBees(on: root)
        addERZDew(on: root)
        addERZGrass(on: root)
        addERZButterfly(on: root)
        addERZStone(on: root)
        addERZSoil(on: root)
        addERZCloth(on: root)
        addERZBase(on: root)
        addERZShadow(on: root)
        polishSoftEmblemTapeMossCrestMaterials(on: root)
    }

    private static func addERZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemTapeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERZStems(on root: SCNNode) {
        if root.childNode(withName: "htERZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemTapeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htERZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemTapeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERZBees(on root: SCNNode) {
        if root.childNode(withName: "htERZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemTapeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERZDew(on root: SCNNode) {
        if root.childNode(withName: "htERZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemTapeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERZGrass(on root: SCNNode) {
        if root.childNode(withName: "htERZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemTapeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemTapeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERZStone(on root: SCNNode) {
        if root.childNode(withName: "htERZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemTapeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERZSoil(on root: SCNNode) {
        if root.childNode(withName: "htERZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEmblemTapeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERZCloth(on root: SCNNode) {
        if root.childNode(withName: "htERZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEmblemTapeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERZBase(on root: SCNNode) {
        if root.childNode(withName: "htERZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEmblemTapeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERZShadow(on root: SCNNode) {
        if root.childNode(withName: "htERZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEmblemTapeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemTapeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
