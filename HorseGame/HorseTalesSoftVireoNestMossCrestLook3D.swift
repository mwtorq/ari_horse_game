import SceneKit
import UIKit

/// Soft HT SoftVireoNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVireoNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBINBlooms(on: root)
        addBINStems(on: root)
        addBINLeaves(on: root)
        addBINBees(on: root)
        addBINDew(on: root)
        addBINGrass(on: root)
        addBINButterfly(on: root)
        addBINStone(on: root)
        addBINSoil(on: root)
        addBINCloth(on: root)
        addBINBase(on: root)
        addBINShadow(on: root)
        polishSoftVireoNestMossCrestMaterials(on: root)
    }

    private static func addBINBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBINBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBINBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softVireoNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBINStems(on root: SCNNode) {
        if root.childNode(withName: "htBINStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBINStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softVireoNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBINLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBINLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBINLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softVireoNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBINBees(on root: SCNNode) {
        if root.childNode(withName: "htBINBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBINBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softVireoNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBINDew(on root: SCNNode) {
        if root.childNode(withName: "htBINDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBINDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softVireoNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBINGrass(on root: SCNNode) {
        if root.childNode(withName: "htBINGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBINGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softVireoNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBINButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBINButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBINButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softVireoNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBINStone(on root: SCNNode) {
        if root.childNode(withName: "htBINStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBINStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softVireoNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBINSoil(on root: SCNNode) {
        if root.childNode(withName: "htBINSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBINSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVireoNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBINCloth(on root: SCNNode) {
        if root.childNode(withName: "htBINCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBINCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVireoNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBINBase(on root: SCNNode) {
        if root.childNode(withName: "htBINBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBINBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVireoNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBINShadow(on root: SCNNode) {
        if root.childNode(withName: "htBINShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBINShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVireoNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVireoNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
