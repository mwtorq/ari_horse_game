import SceneKit
import UIKit

/// Soft HT SoftBuckleShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKPBBlooms(on: root)
        addKPBStems(on: root)
        addKPBLeaves(on: root)
        addKPBBees(on: root)
        addKPBDew(on: root)
        addKPBGrass(on: root)
        addKPBButterfly(on: root)
        addKPBStone(on: root)
        addKPBSoil(on: root)
        addKPBCloth(on: root)
        addKPBBase(on: root)
        addKPBShadow(on: root)
        polishSoftBuckleShelfBarnMossCrestMaterials(on: root)
    }

    private static func addKPBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKPBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPBStems(on root: SCNNode) {
        if root.childNode(withName: "htKPBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKPBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKPBBees(on root: SCNNode) {
        if root.childNode(withName: "htKPBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPBDew(on root: SCNNode) {
        if root.childNode(withName: "htKPBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKPBGrass(on root: SCNNode) {
        if root.childNode(withName: "htKPBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKPBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKPBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPBStone(on root: SCNNode) {
        if root.childNode(withName: "htKPBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPBSoil(on root: SCNNode) {
        if root.childNode(withName: "htKPBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBuckleShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPBCloth(on root: SCNNode) {
        if root.childNode(withName: "htKPBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBuckleShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPBBase(on root: SCNNode) {
        if root.childNode(withName: "htKPBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBuckleShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPBShadow(on root: SCNNode) {
        if root.childNode(withName: "htKPBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBuckleShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
