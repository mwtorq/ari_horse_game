import SceneKit
import UIKit

/// Soft HT SoftSpoolPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCBBlooms(on: root)
        addKCBStems(on: root)
        addKCBLeaves(on: root)
        addKCBBees(on: root)
        addKCBDew(on: root)
        addKCBGrass(on: root)
        addKCBButterfly(on: root)
        addKCBStone(on: root)
        addKCBSoil(on: root)
        addKCBCloth(on: root)
        addKCBBase(on: root)
        addKCBShadow(on: root)
        polishSoftSpoolPinBarnMossCrestMaterials(on: root)
    }

    private static func addKCBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCBStems(on root: SCNNode) {
        if root.childNode(withName: "htKCBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCBBees(on root: SCNNode) {
        if root.childNode(withName: "htKCBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCBDew(on root: SCNNode) {
        if root.childNode(withName: "htKCBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCBGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCBStone(on root: SCNNode) {
        if root.childNode(withName: "htKCBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCBSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpoolPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCBCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpoolPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCBBase(on root: SCNNode) {
        if root.childNode(withName: "htKCBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpoolPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCBShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpoolPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
