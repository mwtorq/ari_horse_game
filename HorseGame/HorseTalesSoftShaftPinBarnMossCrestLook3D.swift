import SceneKit
import UIKit

/// Soft HT SoftShaftPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGZBlooms(on: root)
        addKGZStems(on: root)
        addKGZLeaves(on: root)
        addKGZBees(on: root)
        addKGZDew(on: root)
        addKGZGrass(on: root)
        addKGZButterfly(on: root)
        addKGZStone(on: root)
        addKGZSoil(on: root)
        addKGZCloth(on: root)
        addKGZBase(on: root)
        addKGZShadow(on: root)
        polishSoftShaftPinBarnMossCrestMaterials(on: root)
    }

    private static func addKGZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGZStems(on root: SCNNode) {
        if root.childNode(withName: "htKGZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGZBees(on root: SCNNode) {
        if root.childNode(withName: "htKGZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGZDew(on root: SCNNode) {
        if root.childNode(withName: "htKGZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGZGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGZStone(on root: SCNNode) {
        if root.childNode(withName: "htKGZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGZSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShaftPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGZCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShaftPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGZBase(on root: SCNNode) {
        if root.childNode(withName: "htKGZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShaftPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGZShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShaftPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
