import SceneKit
import UIKit

/// Soft HT SoftScrollSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIZBlooms(on: root)
        addJIZStems(on: root)
        addJIZLeaves(on: root)
        addJIZBees(on: root)
        addJIZDew(on: root)
        addJIZGrass(on: root)
        addJIZButterfly(on: root)
        addJIZStone(on: root)
        addJIZSoil(on: root)
        addJIZCloth(on: root)
        addJIZBase(on: root)
        addJIZShadow(on: root)
        polishSoftScrollSizeBarnMossCrestMaterials(on: root)
    }

    private static func addJIZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIZStems(on root: SCNNode) {
        if root.childNode(withName: "htJIZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIZBees(on root: SCNNode) {
        if root.childNode(withName: "htJIZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIZDew(on root: SCNNode) {
        if root.childNode(withName: "htJIZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIZStone(on root: SCNNode) {
        if root.childNode(withName: "htJIZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJIZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScrollSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJIZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScrollSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIZBase(on root: SCNNode) {
        if root.childNode(withName: "htJIZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScrollSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScrollSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
