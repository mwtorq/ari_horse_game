import SceneKit
import UIKit

/// Soft HT SoftPennantPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWBBlooms(on: root)
        addIWBStems(on: root)
        addIWBLeaves(on: root)
        addIWBBees(on: root)
        addIWBDew(on: root)
        addIWBGrass(on: root)
        addIWBButterfly(on: root)
        addIWBStone(on: root)
        addIWBSoil(on: root)
        addIWBCloth(on: root)
        addIWBBase(on: root)
        addIWBShadow(on: root)
        polishSoftPennantPinBarnMossCrestMaterials(on: root)
    }

    private static func addIWBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWBStems(on root: SCNNode) {
        if root.childNode(withName: "htIWBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWBBees(on root: SCNNode) {
        if root.childNode(withName: "htIWBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWBDew(on root: SCNNode) {
        if root.childNode(withName: "htIWBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWBGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWBStone(on root: SCNNode) {
        if root.childNode(withName: "htIWBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWBSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPennantPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWBCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPennantPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWBBase(on root: SCNNode) {
        if root.childNode(withName: "htIWBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPennantPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWBShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPennantPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
