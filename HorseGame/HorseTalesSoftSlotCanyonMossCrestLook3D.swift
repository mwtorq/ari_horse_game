import SceneKit
import UIKit

/// Soft HT SoftSlotCanyonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlotCanyonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIueBlooms(on: root)
        addIueStems(on: root)
        addIueLeaves(on: root)
        addIueBees(on: root)
        addIueDew(on: root)
        addIueGrass(on: root)
        addIueButterfly(on: root)
        addIueStone(on: root)
        addIueSoil(on: root)
        addIueCloth(on: root)
        addIueBase(on: root)
        addIueShadow(on: root)
        polishSoftSlotCanyonMossCrestMaterials(on: root)
    }

    private static func addIueBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIueBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIueBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlotCanyonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIueStems(on root: SCNNode) {
        if root.childNode(withName: "htIueStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIueStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlotCanyonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIueLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIueLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIueLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlotCanyonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIueBees(on root: SCNNode) {
        if root.childNode(withName: "htIueBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIueBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlotCanyonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIueDew(on root: SCNNode) {
        if root.childNode(withName: "htIueDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIueDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlotCanyonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIueGrass(on root: SCNNode) {
        if root.childNode(withName: "htIueGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIueGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlotCanyonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIueButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIueButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIueButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlotCanyonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIueStone(on root: SCNNode) {
        if root.childNode(withName: "htIueStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIueStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlotCanyonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIueSoil(on root: SCNNode) {
        if root.childNode(withName: "htIueSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIueSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlotCanyonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIueCloth(on root: SCNNode) {
        if root.childNode(withName: "htIueCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIueCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlotCanyonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIueBase(on root: SCNNode) {
        if root.childNode(withName: "htIueBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIueBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlotCanyonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIueShadow(on root: SCNNode) {
        if root.childNode(withName: "htIueShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIueShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlotCanyonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlotCanyonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
