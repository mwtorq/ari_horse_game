import SceneKit
import UIKit

/// Soft HT SoftTailCombMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTailCombMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATWBlooms(on: root)
        addATWStems(on: root)
        addATWLeaves(on: root)
        addATWBees(on: root)
        addATWDew(on: root)
        addATWGrass(on: root)
        addATWButterfly(on: root)
        addATWStone(on: root)
        addATWSoil(on: root)
        addATWCloth(on: root)
        addATWBase(on: root)
        addATWShadow(on: root)
        polishSoftTailCombMossCrestMaterials(on: root)
    }

    private static func addATWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATWBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTailCombMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATWStems(on root: SCNNode) {
        if root.childNode(withName: "htATWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATWStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTailCombMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATWLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTailCombMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATWBees(on root: SCNNode) {
        if root.childNode(withName: "htATWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATWBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTailCombMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATWDew(on root: SCNNode) {
        if root.childNode(withName: "htATWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATWDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTailCombMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATWGrass(on root: SCNNode) {
        if root.childNode(withName: "htATWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATWGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTailCombMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATWButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTailCombMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATWStone(on root: SCNNode) {
        if root.childNode(withName: "htATWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATWStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTailCombMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATWSoil(on root: SCNNode) {
        if root.childNode(withName: "htATWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATWSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTailCombMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATWCloth(on root: SCNNode) {
        if root.childNode(withName: "htATWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATWCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTailCombMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATWBase(on root: SCNNode) {
        if root.childNode(withName: "htATWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATWBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTailCombMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATWShadow(on root: SCNNode) {
        if root.childNode(withName: "htATWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATWShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTailCombMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTailCombMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
