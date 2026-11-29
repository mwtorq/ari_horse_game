import SceneKit
import UIKit

/// Soft HT SoftTonerBottleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTonerBottleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPYBlooms(on: root)
        addEPYStems(on: root)
        addEPYLeaves(on: root)
        addEPYBees(on: root)
        addEPYDew(on: root)
        addEPYGrass(on: root)
        addEPYButterfly(on: root)
        addEPYStone(on: root)
        addEPYSoil(on: root)
        addEPYCloth(on: root)
        addEPYBase(on: root)
        addEPYShadow(on: root)
        polishSoftTonerBottleMossCrestMaterials(on: root)
    }

    private static func addEPYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTonerBottleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPYStems(on root: SCNNode) {
        if root.childNode(withName: "htEPYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTonerBottleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTonerBottleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPYBees(on root: SCNNode) {
        if root.childNode(withName: "htEPYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTonerBottleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPYDew(on root: SCNNode) {
        if root.childNode(withName: "htEPYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTonerBottleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPYGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTonerBottleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTonerBottleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPYStone(on root: SCNNode) {
        if root.childNode(withName: "htEPYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTonerBottleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPYSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTonerBottleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPYCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTonerBottleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPYBase(on root: SCNNode) {
        if root.childNode(withName: "htEPYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTonerBottleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPYShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTonerBottleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTonerBottleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
