import SceneKit
import UIKit

/// Soft HT SoftDegreaserPaintMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDegreaserPaintMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOWBlooms(on: root)
        addEOWStems(on: root)
        addEOWLeaves(on: root)
        addEOWBees(on: root)
        addEOWDew(on: root)
        addEOWGrass(on: root)
        addEOWButterfly(on: root)
        addEOWStone(on: root)
        addEOWSoil(on: root)
        addEOWCloth(on: root)
        addEOWBase(on: root)
        addEOWShadow(on: root)
        polishSoftDegreaserPaintMossCrestMaterials(on: root)
    }

    private static func addEOWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDegreaserPaintMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOWStems(on root: SCNNode) {
        if root.childNode(withName: "htEOWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDegreaserPaintMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDegreaserPaintMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOWBees(on root: SCNNode) {
        if root.childNode(withName: "htEOWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDegreaserPaintMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOWDew(on root: SCNNode) {
        if root.childNode(withName: "htEOWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDegreaserPaintMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOWGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDegreaserPaintMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDegreaserPaintMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOWStone(on root: SCNNode) {
        if root.childNode(withName: "htEOWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDegreaserPaintMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOWSoil(on root: SCNNode) {
        if root.childNode(withName: "htEOWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDegreaserPaintMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOWCloth(on root: SCNNode) {
        if root.childNode(withName: "htEOWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDegreaserPaintMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOWBase(on root: SCNNode) {
        if root.childNode(withName: "htEOWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDegreaserPaintMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOWShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDegreaserPaintMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDegreaserPaintMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
