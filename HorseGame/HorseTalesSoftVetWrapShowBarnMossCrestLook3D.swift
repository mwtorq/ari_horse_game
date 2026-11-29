import SceneKit
import UIKit

/// Soft HT SoftVetWrapShowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetWrapShowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGABBlooms(on: root)
        addGABStems(on: root)
        addGABLeaves(on: root)
        addGABBees(on: root)
        addGABDew(on: root)
        addGABGrass(on: root)
        addGABButterfly(on: root)
        addGABStone(on: root)
        addGABSoil(on: root)
        addGABCloth(on: root)
        addGABBase(on: root)
        addGABShadow(on: root)
        polishSoftVetWrapShowBarnMossCrestMaterials(on: root)
    }

    private static func addGABBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGABBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGABBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetWrapShowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGABStems(on root: SCNNode) {
        if root.childNode(withName: "htGABStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGABStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetWrapShowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGABLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGABLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGABLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetWrapShowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGABBees(on root: SCNNode) {
        if root.childNode(withName: "htGABBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGABBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetWrapShowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGABDew(on root: SCNNode) {
        if root.childNode(withName: "htGABDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGABDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetWrapShowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGABGrass(on root: SCNNode) {
        if root.childNode(withName: "htGABGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGABGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetWrapShowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGABButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGABButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGABButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetWrapShowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGABStone(on root: SCNNode) {
        if root.childNode(withName: "htGABStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGABStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetWrapShowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGABSoil(on root: SCNNode) {
        if root.childNode(withName: "htGABSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGABSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetWrapShowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGABCloth(on root: SCNNode) {
        if root.childNode(withName: "htGABCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGABCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetWrapShowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGABBase(on root: SCNNode) {
        if root.childNode(withName: "htGABBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGABBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetWrapShowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGABShadow(on root: SCNNode) {
        if root.childNode(withName: "htGABShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGABShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetWrapShowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetWrapShowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
