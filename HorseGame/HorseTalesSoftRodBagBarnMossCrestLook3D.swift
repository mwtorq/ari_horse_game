import SceneKit
import UIKit

/// Soft HT SoftRodBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKIPBlooms(on: root)
        addKIPStems(on: root)
        addKIPLeaves(on: root)
        addKIPBees(on: root)
        addKIPDew(on: root)
        addKIPGrass(on: root)
        addKIPButterfly(on: root)
        addKIPStone(on: root)
        addKIPSoil(on: root)
        addKIPCloth(on: root)
        addKIPBase(on: root)
        addKIPShadow(on: root)
        polishSoftRodBagBarnMossCrestMaterials(on: root)
    }

    private static func addKIPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKIPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIPStems(on root: SCNNode) {
        if root.childNode(withName: "htKIPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKIPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKIPBees(on root: SCNNode) {
        if root.childNode(withName: "htKIPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIPDew(on root: SCNNode) {
        if root.childNode(withName: "htKIPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKIPGrass(on root: SCNNode) {
        if root.childNode(withName: "htKIPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKIPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKIPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIPStone(on root: SCNNode) {
        if root.childNode(withName: "htKIPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIPSoil(on root: SCNNode) {
        if root.childNode(withName: "htKIPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRodBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIPCloth(on root: SCNNode) {
        if root.childNode(withName: "htKIPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRodBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIPBase(on root: SCNNode) {
        if root.childNode(withName: "htKIPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRodBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIPShadow(on root: SCNNode) {
        if root.childNode(withName: "htKIPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRodBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
