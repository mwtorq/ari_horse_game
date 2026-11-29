import SceneKit
import UIKit

/// Soft HT SoftSpeltRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpeltRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADWBlooms(on: root)
        addADWStems(on: root)
        addADWLeaves(on: root)
        addADWBees(on: root)
        addADWDew(on: root)
        addADWGrass(on: root)
        addADWButterfly(on: root)
        addADWStone(on: root)
        addADWSoil(on: root)
        addADWCloth(on: root)
        addADWBase(on: root)
        addADWShadow(on: root)
        polishSoftSpeltRowMossCrestMaterials(on: root)
    }

    private static func addADWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADWBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpeltRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADWStems(on root: SCNNode) {
        if root.childNode(withName: "htADWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADWStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpeltRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADWLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpeltRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADWBees(on root: SCNNode) {
        if root.childNode(withName: "htADWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADWBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpeltRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADWDew(on root: SCNNode) {
        if root.childNode(withName: "htADWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADWDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpeltRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADWGrass(on root: SCNNode) {
        if root.childNode(withName: "htADWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADWGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpeltRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADWButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpeltRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADWStone(on root: SCNNode) {
        if root.childNode(withName: "htADWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADWStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpeltRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADWSoil(on root: SCNNode) {
        if root.childNode(withName: "htADWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADWSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpeltRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADWCloth(on root: SCNNode) {
        if root.childNode(withName: "htADWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADWCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpeltRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADWBase(on root: SCNNode) {
        if root.childNode(withName: "htADWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADWBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpeltRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADWShadow(on root: SCNNode) {
        if root.childNode(withName: "htADWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADWShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpeltRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpeltRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
