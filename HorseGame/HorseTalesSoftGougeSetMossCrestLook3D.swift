import SceneKit
import UIKit

/// Soft HT SoftGougeSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGougeSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBWBlooms(on: root)
        addDBWStems(on: root)
        addDBWLeaves(on: root)
        addDBWBees(on: root)
        addDBWDew(on: root)
        addDBWGrass(on: root)
        addDBWButterfly(on: root)
        addDBWStone(on: root)
        addDBWSoil(on: root)
        addDBWCloth(on: root)
        addDBWBase(on: root)
        addDBWShadow(on: root)
        polishSoftGougeSetMossCrestMaterials(on: root)
    }

    private static func addDBWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBWBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGougeSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBWStems(on root: SCNNode) {
        if root.childNode(withName: "htDBWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBWStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGougeSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBWLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGougeSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBWBees(on root: SCNNode) {
        if root.childNode(withName: "htDBWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBWBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGougeSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBWDew(on root: SCNNode) {
        if root.childNode(withName: "htDBWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBWDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGougeSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBWGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGougeSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBWButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGougeSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBWStone(on root: SCNNode) {
        if root.childNode(withName: "htDBWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBWStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGougeSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBWSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGougeSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBWCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGougeSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBWBase(on root: SCNNode) {
        if root.childNode(withName: "htDBWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBWBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGougeSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBWShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGougeSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGougeSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
