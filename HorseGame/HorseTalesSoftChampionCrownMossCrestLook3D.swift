import SceneKit
import UIKit

/// Soft HT SoftChampionCrownMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionCrownMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCBBlooms(on: root)
        addJCBStems(on: root)
        addJCBLeaves(on: root)
        addJCBBees(on: root)
        addJCBDew(on: root)
        addJCBGrass(on: root)
        addJCBButterfly(on: root)
        addJCBStone(on: root)
        addJCBSoil(on: root)
        addJCBCloth(on: root)
        addJCBBase(on: root)
        addJCBShadow(on: root)
        polishSoftChampionCrownMossCrestMaterials(on: root)
    }

    private static func addJCBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionCrownMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCBStems(on root: SCNNode) {
        if root.childNode(withName: "htJCBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionCrownMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionCrownMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCBBees(on root: SCNNode) {
        if root.childNode(withName: "htJCBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionCrownMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCBDew(on root: SCNNode) {
        if root.childNode(withName: "htJCBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionCrownMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionCrownMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionCrownMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCBStone(on root: SCNNode) {
        if root.childNode(withName: "htJCBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionCrownMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChampionCrownMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChampionCrownMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCBBase(on root: SCNNode) {
        if root.childNode(withName: "htJCBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChampionCrownMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChampionCrownMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionCrownMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
