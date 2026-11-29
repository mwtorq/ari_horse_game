import SceneKit
import UIKit

/// Soft HT SoftInkGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKYBlooms(on: root)
        addJKYStems(on: root)
        addJKYLeaves(on: root)
        addJKYBees(on: root)
        addJKYDew(on: root)
        addJKYGrass(on: root)
        addJKYButterfly(on: root)
        addJKYStone(on: root)
        addJKYSoil(on: root)
        addJKYCloth(on: root)
        addJKYBase(on: root)
        addJKYShadow(on: root)
        polishSoftInkGoldBarnMossCrestMaterials(on: root)
    }

    private static func addJKYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKYStems(on root: SCNNode) {
        if root.childNode(withName: "htJKYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKYBees(on root: SCNNode) {
        if root.childNode(withName: "htJKYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKYDew(on root: SCNNode) {
        if root.childNode(withName: "htJKYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKYStone(on root: SCNNode) {
        if root.childNode(withName: "htJKYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInkGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInkGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKYBase(on root: SCNNode) {
        if root.childNode(withName: "htJKYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInkGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInkGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
