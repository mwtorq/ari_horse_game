import SceneKit
import UIKit

/// Soft HT SoftSottobancaPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSottobancaPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQMBlooms(on: root)
        addBQMStems(on: root)
        addBQMLeaves(on: root)
        addBQMBees(on: root)
        addBQMDew(on: root)
        addBQMGrass(on: root)
        addBQMButterfly(on: root)
        addBQMStone(on: root)
        addBQMSoil(on: root)
        addBQMCloth(on: root)
        addBQMBase(on: root)
        addBQMShadow(on: root)
        polishSoftSottobancaPigeonMossCrestMaterials(on: root)
    }

    private static func addBQMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQMBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSottobancaPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQMStems(on root: SCNNode) {
        if root.childNode(withName: "htBQMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQMStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSottobancaPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQMLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSottobancaPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQMBees(on root: SCNNode) {
        if root.childNode(withName: "htBQMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQMBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSottobancaPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQMDew(on root: SCNNode) {
        if root.childNode(withName: "htBQMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQMDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSottobancaPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQMGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSottobancaPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQMButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSottobancaPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQMStone(on root: SCNNode) {
        if root.childNode(withName: "htBQMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQMStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSottobancaPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQMSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSottobancaPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQMCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSottobancaPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQMBase(on root: SCNNode) {
        if root.childNode(withName: "htBQMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQMBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSottobancaPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQMShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSottobancaPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSottobancaPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
