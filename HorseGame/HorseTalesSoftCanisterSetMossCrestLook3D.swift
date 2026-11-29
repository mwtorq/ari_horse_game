import SceneKit
import UIKit

/// Soft HT SoftCanisterSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCanisterSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUIBlooms(on: root)
        addDUIStems(on: root)
        addDUILeaves(on: root)
        addDUIBees(on: root)
        addDUIDew(on: root)
        addDUIGrass(on: root)
        addDUIButterfly(on: root)
        addDUIStone(on: root)
        addDUISoil(on: root)
        addDUICloth(on: root)
        addDUIBase(on: root)
        addDUIShadow(on: root)
        polishSoftCanisterSetMossCrestMaterials(on: root)
    }

    private static func addDUIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCanisterSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUIStems(on root: SCNNode) {
        if root.childNode(withName: "htDUIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCanisterSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCanisterSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUIBees(on root: SCNNode) {
        if root.childNode(withName: "htDUIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCanisterSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUIDew(on root: SCNNode) {
        if root.childNode(withName: "htDUIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCanisterSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCanisterSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCanisterSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUIStone(on root: SCNNode) {
        if root.childNode(withName: "htDUIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCanisterSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUISoil(on root: SCNNode) {
        if root.childNode(withName: "htDUISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCanisterSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUICloth(on root: SCNNode) {
        if root.childNode(withName: "htDUICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCanisterSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUIBase(on root: SCNNode) {
        if root.childNode(withName: "htDUIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCanisterSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCanisterSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCanisterSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
