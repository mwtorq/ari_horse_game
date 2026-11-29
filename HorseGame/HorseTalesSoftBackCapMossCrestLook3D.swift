import SceneKit
import UIKit

/// Soft HT SoftBackCapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBackCapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIYBlooms(on: root)
        addEIYStems(on: root)
        addEIYLeaves(on: root)
        addEIYBees(on: root)
        addEIYDew(on: root)
        addEIYGrass(on: root)
        addEIYButterfly(on: root)
        addEIYStone(on: root)
        addEIYSoil(on: root)
        addEIYCloth(on: root)
        addEIYBase(on: root)
        addEIYShadow(on: root)
        polishSoftBackCapMossCrestMaterials(on: root)
    }

    private static func addEIYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBackCapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIYStems(on root: SCNNode) {
        if root.childNode(withName: "htEIYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBackCapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBackCapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIYBees(on root: SCNNode) {
        if root.childNode(withName: "htEIYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBackCapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIYDew(on root: SCNNode) {
        if root.childNode(withName: "htEIYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBackCapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIYGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBackCapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBackCapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIYStone(on root: SCNNode) {
        if root.childNode(withName: "htEIYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBackCapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIYSoil(on root: SCNNode) {
        if root.childNode(withName: "htEIYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBackCapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIYCloth(on root: SCNNode) {
        if root.childNode(withName: "htEIYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBackCapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIYBase(on root: SCNNode) {
        if root.childNode(withName: "htEIYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBackCapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIYShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBackCapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBackCapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
