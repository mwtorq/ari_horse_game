import SceneKit
import UIKit

/// Soft HT SoftMedalSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQBBlooms(on: root)
        addIQBStems(on: root)
        addIQBLeaves(on: root)
        addIQBBees(on: root)
        addIQBDew(on: root)
        addIQBGrass(on: root)
        addIQBButterfly(on: root)
        addIQBStone(on: root)
        addIQBSoil(on: root)
        addIQBCloth(on: root)
        addIQBBase(on: root)
        addIQBShadow(on: root)
        polishSoftMedalSilverBarnMossCrestMaterials(on: root)
    }

    private static func addIQBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQBStems(on root: SCNNode) {
        if root.childNode(withName: "htIQBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQBBees(on root: SCNNode) {
        if root.childNode(withName: "htIQBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQBDew(on root: SCNNode) {
        if root.childNode(withName: "htIQBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQBGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQBStone(on root: SCNNode) {
        if root.childNode(withName: "htIQBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQBSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedalSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQBCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedalSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQBBase(on root: SCNNode) {
        if root.childNode(withName: "htIQBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedalSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQBShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedalSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
