import SceneKit
import UIKit

/// Soft HT SoftBandClampPliersMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandClampPliersMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETBBlooms(on: root)
        addETBStems(on: root)
        addETBLeaves(on: root)
        addETBBees(on: root)
        addETBDew(on: root)
        addETBGrass(on: root)
        addETBButterfly(on: root)
        addETBStone(on: root)
        addETBSoil(on: root)
        addETBCloth(on: root)
        addETBBase(on: root)
        addETBShadow(on: root)
        polishSoftBandClampPliersMossCrestMaterials(on: root)
    }

    private static func addETBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandClampPliersMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETBStems(on root: SCNNode) {
        if root.childNode(withName: "htETBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandClampPliersMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandClampPliersMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETBBees(on root: SCNNode) {
        if root.childNode(withName: "htETBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandClampPliersMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETBDew(on root: SCNNode) {
        if root.childNode(withName: "htETBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandClampPliersMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETBGrass(on root: SCNNode) {
        if root.childNode(withName: "htETBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandClampPliersMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandClampPliersMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETBStone(on root: SCNNode) {
        if root.childNode(withName: "htETBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandClampPliersMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETBSoil(on root: SCNNode) {
        if root.childNode(withName: "htETBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBandClampPliersMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETBCloth(on root: SCNNode) {
        if root.childNode(withName: "htETBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBandClampPliersMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETBBase(on root: SCNNode) {
        if root.childNode(withName: "htETBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBandClampPliersMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETBShadow(on root: SCNNode) {
        if root.childNode(withName: "htETBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBandClampPliersMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandClampPliersMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
