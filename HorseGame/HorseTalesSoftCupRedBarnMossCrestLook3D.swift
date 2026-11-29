import SceneKit
import UIKit

/// Soft HT SoftCupRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCMBlooms(on: root)
        addJCMStems(on: root)
        addJCMLeaves(on: root)
        addJCMBees(on: root)
        addJCMDew(on: root)
        addJCMGrass(on: root)
        addJCMButterfly(on: root)
        addJCMStone(on: root)
        addJCMSoil(on: root)
        addJCMCloth(on: root)
        addJCMBase(on: root)
        addJCMShadow(on: root)
        polishSoftCupRedBarnMossCrestMaterials(on: root)
    }

    private static func addJCMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCMStems(on root: SCNNode) {
        if root.childNode(withName: "htJCMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCMBees(on root: SCNNode) {
        if root.childNode(withName: "htJCMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCMDew(on root: SCNNode) {
        if root.childNode(withName: "htJCMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCMStone(on root: SCNNode) {
        if root.childNode(withName: "htJCMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCupRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCupRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCMBase(on root: SCNNode) {
        if root.childNode(withName: "htJCMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCupRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCupRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
