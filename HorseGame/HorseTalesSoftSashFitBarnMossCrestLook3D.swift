import SceneKit
import UIKit

/// Soft HT SoftSashFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITBBlooms(on: root)
        addITBStems(on: root)
        addITBLeaves(on: root)
        addITBBees(on: root)
        addITBDew(on: root)
        addITBGrass(on: root)
        addITBButterfly(on: root)
        addITBStone(on: root)
        addITBSoil(on: root)
        addITBCloth(on: root)
        addITBBase(on: root)
        addITBShadow(on: root)
        polishSoftSashFitBarnMossCrestMaterials(on: root)
    }

    private static func addITBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITBStems(on root: SCNNode) {
        if root.childNode(withName: "htITBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITBBees(on root: SCNNode) {
        if root.childNode(withName: "htITBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITBDew(on root: SCNNode) {
        if root.childNode(withName: "htITBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITBGrass(on root: SCNNode) {
        if root.childNode(withName: "htITBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITBStone(on root: SCNNode) {
        if root.childNode(withName: "htITBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITBSoil(on root: SCNNode) {
        if root.childNode(withName: "htITBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSashFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITBCloth(on root: SCNNode) {
        if root.childNode(withName: "htITBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSashFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITBBase(on root: SCNNode) {
        if root.childNode(withName: "htITBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSashFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITBShadow(on root: SCNNode) {
        if root.childNode(withName: "htITBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSashFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
