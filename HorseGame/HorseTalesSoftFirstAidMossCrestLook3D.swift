import SceneKit
import UIKit

/// Soft HT SoftFirstAidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFirstAidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEieBlooms(on: root)
        addEieStems(on: root)
        addEieLeaves(on: root)
        addEieBees(on: root)
        addEieDew(on: root)
        addEieGrass(on: root)
        addEieButterfly(on: root)
        addEieStone(on: root)
        addEieSoil(on: root)
        addEieCloth(on: root)
        addEieBase(on: root)
        addEieShadow(on: root)
        polishSoftFirstAidMossCrestMaterials(on: root)
    }

    private static func addEieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEieBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFirstAidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEieStems(on root: SCNNode) {
        if root.childNode(withName: "htEieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEieStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFirstAidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEieLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFirstAidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEieBees(on root: SCNNode) {
        if root.childNode(withName: "htEieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEieBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFirstAidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEieDew(on root: SCNNode) {
        if root.childNode(withName: "htEieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEieDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFirstAidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEieGrass(on root: SCNNode) {
        if root.childNode(withName: "htEieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEieGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFirstAidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEieButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFirstAidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEieStone(on root: SCNNode) {
        if root.childNode(withName: "htEieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEieStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFirstAidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEieSoil(on root: SCNNode) {
        if root.childNode(withName: "htEieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEieSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFirstAidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEieCloth(on root: SCNNode) {
        if root.childNode(withName: "htEieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEieCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFirstAidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEieBase(on root: SCNNode) {
        if root.childNode(withName: "htEieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEieBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFirstAidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEieShadow(on root: SCNNode) {
        if root.childNode(withName: "htEieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEieShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFirstAidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFirstAidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
