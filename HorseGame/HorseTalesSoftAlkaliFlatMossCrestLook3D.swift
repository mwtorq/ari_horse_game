import SceneKit
import UIKit

/// Soft HT SoftAlkaliFlatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlkaliFlatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZieBlooms(on: root)
        addZieStems(on: root)
        addZieLeaves(on: root)
        addZieBees(on: root)
        addZieDew(on: root)
        addZieGrass(on: root)
        addZieButterfly(on: root)
        addZieStone(on: root)
        addZieSoil(on: root)
        addZieCloth(on: root)
        addZieBase(on: root)
        addZieShadow(on: root)
        polishSoftAlkaliFlatMossCrestMaterials(on: root)
    }

    private static func addZieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZieBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlkaliFlatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZieStems(on root: SCNNode) {
        if root.childNode(withName: "htZieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZieStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlkaliFlatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZieLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlkaliFlatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZieBees(on root: SCNNode) {
        if root.childNode(withName: "htZieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZieBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlkaliFlatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZieDew(on root: SCNNode) {
        if root.childNode(withName: "htZieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZieDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlkaliFlatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZieGrass(on root: SCNNode) {
        if root.childNode(withName: "htZieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZieGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlkaliFlatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZieButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlkaliFlatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZieStone(on root: SCNNode) {
        if root.childNode(withName: "htZieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZieStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlkaliFlatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZieSoil(on root: SCNNode) {
        if root.childNode(withName: "htZieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZieSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAlkaliFlatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZieCloth(on root: SCNNode) {
        if root.childNode(withName: "htZieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZieCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAlkaliFlatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZieBase(on root: SCNNode) {
        if root.childNode(withName: "htZieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZieBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAlkaliFlatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZieShadow(on root: SCNNode) {
        if root.childNode(withName: "htZieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZieShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAlkaliFlatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlkaliFlatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
