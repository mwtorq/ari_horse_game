import SceneKit
import UIKit

/// Soft HT SoftBalancedRockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBalancedRockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNueBlooms(on: root)
        addNueStems(on: root)
        addNueLeaves(on: root)
        addNueBees(on: root)
        addNueDew(on: root)
        addNueGrass(on: root)
        addNueButterfly(on: root)
        addNueStone(on: root)
        addNueSoil(on: root)
        addNueCloth(on: root)
        addNueBase(on: root)
        addNueShadow(on: root)
        polishSoftBalancedRockMossCrestMaterials(on: root)
    }

    private static func addNueBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNueBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNueBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBalancedRockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNueStems(on root: SCNNode) {
        if root.childNode(withName: "htNueStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNueStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBalancedRockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNueLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNueLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNueLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBalancedRockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNueBees(on root: SCNNode) {
        if root.childNode(withName: "htNueBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNueBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBalancedRockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNueDew(on root: SCNNode) {
        if root.childNode(withName: "htNueDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNueDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBalancedRockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNueGrass(on root: SCNNode) {
        if root.childNode(withName: "htNueGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNueGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBalancedRockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNueButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNueButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNueButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBalancedRockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNueStone(on root: SCNNode) {
        if root.childNode(withName: "htNueStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNueStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBalancedRockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNueSoil(on root: SCNNode) {
        if root.childNode(withName: "htNueSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNueSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBalancedRockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNueCloth(on root: SCNNode) {
        if root.childNode(withName: "htNueCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNueCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBalancedRockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNueBase(on root: SCNNode) {
        if root.childNode(withName: "htNueBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNueBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBalancedRockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNueShadow(on root: SCNNode) {
        if root.childNode(withName: "htNueShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNueShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBalancedRockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBalancedRockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
