import SceneKit
import UIKit

/// Soft HT SoftScoopShovelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScoopShovelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLMBlooms(on: root)
        addDLMStems(on: root)
        addDLMLeaves(on: root)
        addDLMBees(on: root)
        addDLMDew(on: root)
        addDLMGrass(on: root)
        addDLMButterfly(on: root)
        addDLMStone(on: root)
        addDLMSoil(on: root)
        addDLMCloth(on: root)
        addDLMBase(on: root)
        addDLMShadow(on: root)
        polishSoftScoopShovelMossCrestMaterials(on: root)
    }

    private static func addDLMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLMBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softScoopShovelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLMStems(on root: SCNNode) {
        if root.childNode(withName: "htDLMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLMStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softScoopShovelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLMLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softScoopShovelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLMBees(on root: SCNNode) {
        if root.childNode(withName: "htDLMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLMBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softScoopShovelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLMDew(on root: SCNNode) {
        if root.childNode(withName: "htDLMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLMDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softScoopShovelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLMGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softScoopShovelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLMButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softScoopShovelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLMStone(on root: SCNNode) {
        if root.childNode(withName: "htDLMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLMStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softScoopShovelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLMSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScoopShovelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLMCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScoopShovelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLMBase(on root: SCNNode) {
        if root.childNode(withName: "htDLMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLMBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScoopShovelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLMShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScoopShovelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScoopShovelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
