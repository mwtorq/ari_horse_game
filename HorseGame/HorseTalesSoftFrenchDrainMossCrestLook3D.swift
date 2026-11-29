import SceneKit
import UIKit

/// Soft HT SoftFrenchDrainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrenchDrainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNVBlooms(on: root)
        addDNVStems(on: root)
        addDNVLeaves(on: root)
        addDNVBees(on: root)
        addDNVDew(on: root)
        addDNVGrass(on: root)
        addDNVButterfly(on: root)
        addDNVStone(on: root)
        addDNVSoil(on: root)
        addDNVCloth(on: root)
        addDNVBase(on: root)
        addDNVShadow(on: root)
        polishSoftFrenchDrainMossCrestMaterials(on: root)
    }

    private static func addDNVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrenchDrainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNVStems(on root: SCNNode) {
        if root.childNode(withName: "htDNVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrenchDrainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrenchDrainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNVBees(on root: SCNNode) {
        if root.childNode(withName: "htDNVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrenchDrainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNVDew(on root: SCNNode) {
        if root.childNode(withName: "htDNVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrenchDrainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrenchDrainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrenchDrainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNVStone(on root: SCNNode) {
        if root.childNode(withName: "htDNVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrenchDrainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFrenchDrainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFrenchDrainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNVBase(on root: SCNNode) {
        if root.childNode(withName: "htDNVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFrenchDrainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFrenchDrainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrenchDrainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
