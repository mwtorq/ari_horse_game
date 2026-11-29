import SceneKit
import UIKit

/// Soft HT SoftRollPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTMBlooms(on: root)
        addJTMStems(on: root)
        addJTMLeaves(on: root)
        addJTMBees(on: root)
        addJTMDew(on: root)
        addJTMGrass(on: root)
        addJTMButterfly(on: root)
        addJTMStone(on: root)
        addJTMSoil(on: root)
        addJTMCloth(on: root)
        addJTMBase(on: root)
        addJTMShadow(on: root)
        polishSoftRollPinBarnMossCrestMaterials(on: root)
    }

    private static func addJTMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTMStems(on root: SCNNode) {
        if root.childNode(withName: "htJTMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTMBees(on root: SCNNode) {
        if root.childNode(withName: "htJTMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTMDew(on root: SCNNode) {
        if root.childNode(withName: "htJTMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTMStone(on root: SCNNode) {
        if root.childNode(withName: "htJTMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTMBase(on root: SCNNode) {
        if root.childNode(withName: "htJTMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
