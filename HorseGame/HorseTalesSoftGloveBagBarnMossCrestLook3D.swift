import SceneKit
import UIKit

/// Soft HT SoftGloveBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIEBBlooms(on: root)
        addIEBStems(on: root)
        addIEBLeaves(on: root)
        addIEBBees(on: root)
        addIEBDew(on: root)
        addIEBGrass(on: root)
        addIEBButterfly(on: root)
        addIEBStone(on: root)
        addIEBSoil(on: root)
        addIEBCloth(on: root)
        addIEBBase(on: root)
        addIEBShadow(on: root)
        polishSoftGloveBagBarnMossCrestMaterials(on: root)
    }

    private static func addIEBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIEBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEBStems(on root: SCNNode) {
        if root.childNode(withName: "htIEBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIEBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIEBBees(on root: SCNNode) {
        if root.childNode(withName: "htIEBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEBDew(on root: SCNNode) {
        if root.childNode(withName: "htIEBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIEBGrass(on root: SCNNode) {
        if root.childNode(withName: "htIEBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIEBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIEBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEBStone(on root: SCNNode) {
        if root.childNode(withName: "htIEBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEBSoil(on root: SCNNode) {
        if root.childNode(withName: "htIEBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGloveBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEBCloth(on root: SCNNode) {
        if root.childNode(withName: "htIEBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGloveBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEBBase(on root: SCNNode) {
        if root.childNode(withName: "htIEBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGloveBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEBShadow(on root: SCNNode) {
        if root.childNode(withName: "htIEBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGloveBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
