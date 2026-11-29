import SceneKit
import UIKit

/// Soft HT SoftBitShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZWBlooms(on: root)
        addHZWStems(on: root)
        addHZWLeaves(on: root)
        addHZWBees(on: root)
        addHZWDew(on: root)
        addHZWGrass(on: root)
        addHZWButterfly(on: root)
        addHZWStone(on: root)
        addHZWSoil(on: root)
        addHZWCloth(on: root)
        addHZWBase(on: root)
        addHZWShadow(on: root)
        polishSoftBitShelfBarnMossCrestMaterials(on: root)
    }

    private static func addHZWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZWStems(on root: SCNNode) {
        if root.childNode(withName: "htHZWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZWBees(on root: SCNNode) {
        if root.childNode(withName: "htHZWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZWDew(on root: SCNNode) {
        if root.childNode(withName: "htHZWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZWStone(on root: SCNNode) {
        if root.childNode(withName: "htHZWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBitShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBitShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZWBase(on root: SCNNode) {
        if root.childNode(withName: "htHZWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBitShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBitShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
