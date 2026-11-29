import SceneKit
import UIKit

/// Soft HT SoftShaftGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGBBlooms(on: root)
        addKGBStems(on: root)
        addKGBLeaves(on: root)
        addKGBBees(on: root)
        addKGBDew(on: root)
        addKGBGrass(on: root)
        addKGBButterfly(on: root)
        addKGBStone(on: root)
        addKGBSoil(on: root)
        addKGBCloth(on: root)
        addKGBBase(on: root)
        addKGBShadow(on: root)
        polishSoftShaftGreenBarnMossCrestMaterials(on: root)
    }

    private static func addKGBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGBStems(on root: SCNNode) {
        if root.childNode(withName: "htKGBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGBBees(on root: SCNNode) {
        if root.childNode(withName: "htKGBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGBDew(on root: SCNNode) {
        if root.childNode(withName: "htKGBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGBGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGBStone(on root: SCNNode) {
        if root.childNode(withName: "htKGBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGBSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShaftGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGBCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShaftGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGBBase(on root: SCNNode) {
        if root.childNode(withName: "htKGBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShaftGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGBShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShaftGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
