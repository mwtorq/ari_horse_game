import SceneKit
import UIKit

/// Soft HT SoftSunscreenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSunscreenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGieBlooms(on: root)
        addGieStems(on: root)
        addGieLeaves(on: root)
        addGieBees(on: root)
        addGieDew(on: root)
        addGieGrass(on: root)
        addGieButterfly(on: root)
        addGieStone(on: root)
        addGieSoil(on: root)
        addGieCloth(on: root)
        addGieBase(on: root)
        addGieShadow(on: root)
        polishSoftSunscreenMossCrestMaterials(on: root)
    }

    private static func addGieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGieBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSunscreenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGieStems(on root: SCNNode) {
        if root.childNode(withName: "htGieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGieStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSunscreenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGieLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSunscreenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGieBees(on root: SCNNode) {
        if root.childNode(withName: "htGieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGieBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSunscreenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGieDew(on root: SCNNode) {
        if root.childNode(withName: "htGieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGieDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSunscreenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGieGrass(on root: SCNNode) {
        if root.childNode(withName: "htGieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGieGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSunscreenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGieButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSunscreenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGieStone(on root: SCNNode) {
        if root.childNode(withName: "htGieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGieStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSunscreenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGieSoil(on root: SCNNode) {
        if root.childNode(withName: "htGieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGieSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSunscreenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGieCloth(on root: SCNNode) {
        if root.childNode(withName: "htGieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGieCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSunscreenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGieBase(on root: SCNNode) {
        if root.childNode(withName: "htGieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGieBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSunscreenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGieShadow(on root: SCNNode) {
        if root.childNode(withName: "htGieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGieShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSunscreenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSunscreenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
