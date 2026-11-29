import SceneKit
import UIKit

/// Soft HT SoftBitBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZMBlooms(on: root)
        addHZMStems(on: root)
        addHZMLeaves(on: root)
        addHZMBees(on: root)
        addHZMDew(on: root)
        addHZMGrass(on: root)
        addHZMButterfly(on: root)
        addHZMStone(on: root)
        addHZMSoil(on: root)
        addHZMCloth(on: root)
        addHZMBase(on: root)
        addHZMShadow(on: root)
        polishSoftBitBagBarnMossCrestMaterials(on: root)
    }

    private static func addHZMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZMStems(on root: SCNNode) {
        if root.childNode(withName: "htHZMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZMBees(on root: SCNNode) {
        if root.childNode(withName: "htHZMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZMDew(on root: SCNNode) {
        if root.childNode(withName: "htHZMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZMStone(on root: SCNNode) {
        if root.childNode(withName: "htHZMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBitBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBitBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZMBase(on root: SCNNode) {
        if root.childNode(withName: "htHZMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBitBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBitBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
