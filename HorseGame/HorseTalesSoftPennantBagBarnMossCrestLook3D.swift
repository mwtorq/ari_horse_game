import SceneKit
import UIKit

/// Soft HT SoftPennantBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVHBlooms(on: root)
        addIVHStems(on: root)
        addIVHLeaves(on: root)
        addIVHBees(on: root)
        addIVHDew(on: root)
        addIVHGrass(on: root)
        addIVHButterfly(on: root)
        addIVHStone(on: root)
        addIVHSoil(on: root)
        addIVHCloth(on: root)
        addIVHBase(on: root)
        addIVHShadow(on: root)
        polishSoftPennantBagBarnMossCrestMaterials(on: root)
    }

    private static func addIVHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVHStems(on root: SCNNode) {
        if root.childNode(withName: "htIVHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVHBees(on root: SCNNode) {
        if root.childNode(withName: "htIVHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVHDew(on root: SCNNode) {
        if root.childNode(withName: "htIVHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVHGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVHStone(on root: SCNNode) {
        if root.childNode(withName: "htIVHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVHSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPennantBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVHCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPennantBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVHBase(on root: SCNNode) {
        if root.childNode(withName: "htIVHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPennantBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVHShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPennantBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
