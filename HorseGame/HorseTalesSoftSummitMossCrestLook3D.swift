import SceneKit
import UIKit

/// Soft HT SoftSummitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSummitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXkwBlooms(on: root)
        addXkwStems(on: root)
        addXkwLeaves(on: root)
        addXkwBees(on: root)
        addXkwDew(on: root)
        addXkwGrass(on: root)
        addXkwButterfly(on: root)
        addXkwStone(on: root)
        addXkwSoil(on: root)
        addXkwCloth(on: root)
        addXkwBase(on: root)
        addXkwShadow(on: root)
        polishSoftSummitMossCrestMaterials(on: root)
    }

    private static func addXkwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXkwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSummitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXkwStems(on root: SCNNode) {
        if root.childNode(withName: "htXkwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSummitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXkwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXkwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSummitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXkwBees(on root: SCNNode) {
        if root.childNode(withName: "htXkwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSummitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXkwDew(on root: SCNNode) {
        if root.childNode(withName: "htXkwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSummitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXkwGrass(on root: SCNNode) {
        if root.childNode(withName: "htXkwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSummitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXkwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXkwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSummitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXkwStone(on root: SCNNode) {
        if root.childNode(withName: "htXkwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSummitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXkwSoil(on root: SCNNode) {
        if root.childNode(withName: "htXkwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSummitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXkwCloth(on root: SCNNode) {
        if root.childNode(withName: "htXkwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSummitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXkwBase(on root: SCNNode) {
        if root.childNode(withName: "htXkwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSummitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXkwShadow(on root: SCNNode) {
        if root.childNode(withName: "htXkwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSummitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSummitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
