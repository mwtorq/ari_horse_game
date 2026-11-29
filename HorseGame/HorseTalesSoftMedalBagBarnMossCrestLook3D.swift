import SceneKit
import UIKit

/// Soft HT SoftMedalBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQHBlooms(on: root)
        addIQHStems(on: root)
        addIQHLeaves(on: root)
        addIQHBees(on: root)
        addIQHDew(on: root)
        addIQHGrass(on: root)
        addIQHButterfly(on: root)
        addIQHStone(on: root)
        addIQHSoil(on: root)
        addIQHCloth(on: root)
        addIQHBase(on: root)
        addIQHShadow(on: root)
        polishSoftMedalBagBarnMossCrestMaterials(on: root)
    }

    private static func addIQHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQHStems(on root: SCNNode) {
        if root.childNode(withName: "htIQHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQHBees(on root: SCNNode) {
        if root.childNode(withName: "htIQHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQHDew(on root: SCNNode) {
        if root.childNode(withName: "htIQHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQHGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQHStone(on root: SCNNode) {
        if root.childNode(withName: "htIQHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQHSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMedalBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQHCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMedalBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQHBase(on root: SCNNode) {
        if root.childNode(withName: "htIQHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMedalBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQHShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMedalBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
