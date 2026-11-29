import SceneKit
import UIKit

/// Soft HT SoftCrownGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGABlooms(on: root)
        addJGAStems(on: root)
        addJGALeaves(on: root)
        addJGABees(on: root)
        addJGADew(on: root)
        addJGAGrass(on: root)
        addJGAButterfly(on: root)
        addJGAStone(on: root)
        addJGASoil(on: root)
        addJGACloth(on: root)
        addJGABase(on: root)
        addJGAShadow(on: root)
        polishSoftCrownGoldBarnMossCrestMaterials(on: root)
    }

    private static func addJGABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGAStems(on root: SCNNode) {
        if root.childNode(withName: "htJGAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGABees(on root: SCNNode) {
        if root.childNode(withName: "htJGABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGADew(on root: SCNNode) {
        if root.childNode(withName: "htJGADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGAStone(on root: SCNNode) {
        if root.childNode(withName: "htJGAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGASoil(on root: SCNNode) {
        if root.childNode(withName: "htJGASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrownGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGACloth(on root: SCNNode) {
        if root.childNode(withName: "htJGACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrownGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGABase(on root: SCNNode) {
        if root.childNode(withName: "htJGABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrownGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrownGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
