import SceneKit
import UIKit

/// Soft HT SoftCrownSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGBBlooms(on: root)
        addJGBStems(on: root)
        addJGBLeaves(on: root)
        addJGBBees(on: root)
        addJGBDew(on: root)
        addJGBGrass(on: root)
        addJGBButterfly(on: root)
        addJGBStone(on: root)
        addJGBSoil(on: root)
        addJGBCloth(on: root)
        addJGBBase(on: root)
        addJGBShadow(on: root)
        polishSoftCrownSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJGBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGBStems(on root: SCNNode) {
        if root.childNode(withName: "htJGBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGBBees(on root: SCNNode) {
        if root.childNode(withName: "htJGBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGBDew(on root: SCNNode) {
        if root.childNode(withName: "htJGBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGBStone(on root: SCNNode) {
        if root.childNode(withName: "htJGBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJGBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrownSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJGBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrownSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGBBase(on root: SCNNode) {
        if root.childNode(withName: "htJGBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrownSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrownSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
