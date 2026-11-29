import SceneKit
import UIKit

/// Soft HT SoftScrollingWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollingWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDZBlooms(on: root)
        addCDZStems(on: root)
        addCDZLeaves(on: root)
        addCDZBees(on: root)
        addCDZDew(on: root)
        addCDZGrass(on: root)
        addCDZButterfly(on: root)
        addCDZStone(on: root)
        addCDZSoil(on: root)
        addCDZCloth(on: root)
        addCDZBase(on: root)
        addCDZShadow(on: root)
        polishSoftScrollingWrenchMossCrestMaterials(on: root)
    }

    private static func addCDZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDZBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollingWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDZStems(on root: SCNNode) {
        if root.childNode(withName: "htCDZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDZStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollingWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDZLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollingWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDZBees(on root: SCNNode) {
        if root.childNode(withName: "htCDZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDZBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollingWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDZDew(on root: SCNNode) {
        if root.childNode(withName: "htCDZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDZDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollingWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDZGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollingWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDZButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollingWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDZStone(on root: SCNNode) {
        if root.childNode(withName: "htCDZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDZStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollingWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDZSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrollingWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDZCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrollingWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDZBase(on root: SCNNode) {
        if root.childNode(withName: "htCDZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDZBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrollingWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDZShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrollingWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollingWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
