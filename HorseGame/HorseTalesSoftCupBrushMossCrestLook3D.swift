import SceneKit
import UIKit

/// Soft HT SoftCupBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCQBlooms(on: root)
        addJCQStems(on: root)
        addJCQLeaves(on: root)
        addJCQBees(on: root)
        addJCQDew(on: root)
        addJCQGrass(on: root)
        addJCQButterfly(on: root)
        addJCQStone(on: root)
        addJCQSoil(on: root)
        addJCQCloth(on: root)
        addJCQBase(on: root)
        addJCQShadow(on: root)
        polishSoftCupBrushMossCrestMaterials(on: root)
    }

    private static func addJCQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCQStems(on root: SCNNode) {
        if root.childNode(withName: "htJCQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCQBees(on root: SCNNode) {
        if root.childNode(withName: "htJCQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCQDew(on root: SCNNode) {
        if root.childNode(withName: "htJCQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCQStone(on root: SCNNode) {
        if root.childNode(withName: "htJCQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCupBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCupBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCQBase(on root: SCNNode) {
        if root.childNode(withName: "htJCQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCupBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCupBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
