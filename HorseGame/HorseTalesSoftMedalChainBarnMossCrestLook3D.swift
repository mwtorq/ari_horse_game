import SceneKit
import UIKit

/// Soft HT SoftMedalChainBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalChainBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRBBlooms(on: root)
        addIRBStems(on: root)
        addIRBLeaves(on: root)
        addIRBBees(on: root)
        addIRBDew(on: root)
        addIRBGrass(on: root)
        addIRBButterfly(on: root)
        addIRBStone(on: root)
        addIRBSoil(on: root)
        addIRBCloth(on: root)
        addIRBBase(on: root)
        addIRBShadow(on: root)
        polishSoftMedalChainBarnMossCrestMaterials(on: root)
    }

    private static func addIRBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalChainBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRBStems(on root: SCNNode) {
        if root.childNode(withName: "htIRBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalChainBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalChainBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRBBees(on root: SCNNode) {
        if root.childNode(withName: "htIRBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalChainBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRBDew(on root: SCNNode) {
        if root.childNode(withName: "htIRBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalChainBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRBGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalChainBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalChainBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRBStone(on root: SCNNode) {
        if root.childNode(withName: "htIRBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalChainBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRBSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMedalChainBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRBCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMedalChainBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRBBase(on root: SCNNode) {
        if root.childNode(withName: "htIRBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMedalChainBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRBShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMedalChainBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalChainBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
