import SceneKit
import UIKit

/// Soft HT SoftCupPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDMBlooms(on: root)
        addJDMStems(on: root)
        addJDMLeaves(on: root)
        addJDMBees(on: root)
        addJDMDew(on: root)
        addJDMGrass(on: root)
        addJDMButterfly(on: root)
        addJDMStone(on: root)
        addJDMSoil(on: root)
        addJDMCloth(on: root)
        addJDMBase(on: root)
        addJDMShadow(on: root)
        polishSoftCupPinBarnMossCrestMaterials(on: root)
    }

    private static func addJDMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDMStems(on root: SCNNode) {
        if root.childNode(withName: "htJDMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDMBees(on root: SCNNode) {
        if root.childNode(withName: "htJDMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDMDew(on root: SCNNode) {
        if root.childNode(withName: "htJDMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDMStone(on root: SCNNode) {
        if root.childNode(withName: "htJDMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCupPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCupPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDMBase(on root: SCNNode) {
        if root.childNode(withName: "htJDMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCupPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCupPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
