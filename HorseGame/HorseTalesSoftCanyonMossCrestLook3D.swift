import SceneKit
import UIKit

/// Soft HT SoftCanyonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCanyonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEueBlooms(on: root)
        addEueStems(on: root)
        addEueLeaves(on: root)
        addEueBees(on: root)
        addEueDew(on: root)
        addEueGrass(on: root)
        addEueButterfly(on: root)
        addEueStone(on: root)
        addEueSoil(on: root)
        addEueCloth(on: root)
        addEueBase(on: root)
        addEueShadow(on: root)
        polishSoftCanyonMossCrestMaterials(on: root)
    }

    private static func addEueBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEueBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEueBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCanyonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEueStems(on root: SCNNode) {
        if root.childNode(withName: "htEueStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEueStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCanyonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEueLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEueLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEueLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCanyonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEueBees(on root: SCNNode) {
        if root.childNode(withName: "htEueBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEueBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCanyonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEueDew(on root: SCNNode) {
        if root.childNode(withName: "htEueDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEueDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCanyonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEueGrass(on root: SCNNode) {
        if root.childNode(withName: "htEueGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEueGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCanyonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEueButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEueButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEueButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCanyonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEueStone(on root: SCNNode) {
        if root.childNode(withName: "htEueStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEueStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCanyonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEueSoil(on root: SCNNode) {
        if root.childNode(withName: "htEueSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEueSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCanyonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEueCloth(on root: SCNNode) {
        if root.childNode(withName: "htEueCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEueCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCanyonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEueBase(on root: SCNNode) {
        if root.childNode(withName: "htEueBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEueBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCanyonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEueShadow(on root: SCNNode) {
        if root.childNode(withName: "htEueShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEueShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCanyonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCanyonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
