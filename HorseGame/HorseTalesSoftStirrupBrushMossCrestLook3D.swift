import SceneKit
import UIKit

/// Soft HT SoftStirrupBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWWBlooms(on: root)
        addHWWStems(on: root)
        addHWWLeaves(on: root)
        addHWWBees(on: root)
        addHWWDew(on: root)
        addHWWGrass(on: root)
        addHWWButterfly(on: root)
        addHWWStone(on: root)
        addHWWSoil(on: root)
        addHWWCloth(on: root)
        addHWWBase(on: root)
        addHWWShadow(on: root)
        polishSoftStirrupBrushMossCrestMaterials(on: root)
    }

    private static func addHWWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWWStems(on root: SCNNode) {
        if root.childNode(withName: "htHWWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWWBees(on root: SCNNode) {
        if root.childNode(withName: "htHWWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWWDew(on root: SCNNode) {
        if root.childNode(withName: "htHWWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWWStone(on root: SCNNode) {
        if root.childNode(withName: "htHWWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStirrupBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStirrupBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWWBase(on root: SCNNode) {
        if root.childNode(withName: "htHWWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStirrupBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStirrupBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
