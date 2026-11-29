import SceneKit
import UIKit

/// Soft HT SoftShaftPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGMBlooms(on: root)
        addKGMStems(on: root)
        addKGMLeaves(on: root)
        addKGMBees(on: root)
        addKGMDew(on: root)
        addKGMGrass(on: root)
        addKGMButterfly(on: root)
        addKGMStone(on: root)
        addKGMSoil(on: root)
        addKGMCloth(on: root)
        addKGMBase(on: root)
        addKGMShadow(on: root)
        polishSoftShaftPegBarnMossCrestMaterials(on: root)
    }

    private static func addKGMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGMStems(on root: SCNNode) {
        if root.childNode(withName: "htKGMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGMBees(on root: SCNNode) {
        if root.childNode(withName: "htKGMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGMDew(on root: SCNNode) {
        if root.childNode(withName: "htKGMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGMGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGMStone(on root: SCNNode) {
        if root.childNode(withName: "htKGMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGMSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShaftPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGMCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShaftPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGMBase(on root: SCNNode) {
        if root.childNode(withName: "htKGMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShaftPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGMShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShaftPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
