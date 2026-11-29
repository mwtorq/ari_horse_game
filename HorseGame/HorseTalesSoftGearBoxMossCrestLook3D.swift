import SceneKit
import UIKit

/// Soft HT SoftGearBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGearBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBYBlooms(on: root)
        addCBYStems(on: root)
        addCBYLeaves(on: root)
        addCBYBees(on: root)
        addCBYDew(on: root)
        addCBYGrass(on: root)
        addCBYButterfly(on: root)
        addCBYStone(on: root)
        addCBYSoil(on: root)
        addCBYCloth(on: root)
        addCBYBase(on: root)
        addCBYShadow(on: root)
        polishSoftGearBoxMossCrestMaterials(on: root)
    }

    private static func addCBYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBYBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGearBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBYStems(on root: SCNNode) {
        if root.childNode(withName: "htCBYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBYStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGearBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBYLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGearBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBYBees(on root: SCNNode) {
        if root.childNode(withName: "htCBYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBYBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGearBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBYDew(on root: SCNNode) {
        if root.childNode(withName: "htCBYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBYDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGearBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBYGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGearBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBYButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGearBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBYStone(on root: SCNNode) {
        if root.childNode(withName: "htCBYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBYStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGearBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBYSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGearBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBYCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGearBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBYBase(on root: SCNNode) {
        if root.childNode(withName: "htCBYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBYBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGearBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBYShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGearBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGearBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
