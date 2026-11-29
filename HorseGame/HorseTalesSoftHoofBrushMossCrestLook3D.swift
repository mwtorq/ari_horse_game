import SceneKit
import UIKit

/// Soft HT SoftHoofBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCBBlooms(on: root)
        addBCBStems(on: root)
        addBCBLeaves(on: root)
        addBCBBees(on: root)
        addBCBDew(on: root)
        addBCBGrass(on: root)
        addBCBButterfly(on: root)
        addBCBStone(on: root)
        addBCBSoil(on: root)
        addBCBCloth(on: root)
        addBCBBase(on: root)
        addBCBShadow(on: root)
        polishSoftHoofBrushMossCrestMaterials(on: root)
    }

    private static func addBCBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCBStems(on root: SCNNode) {
        if root.childNode(withName: "htBCBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCBBees(on root: SCNNode) {
        if root.childNode(withName: "htBCBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCBDew(on root: SCNNode) {
        if root.childNode(withName: "htBCBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCBStone(on root: SCNNode) {
        if root.childNode(withName: "htBCBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHoofBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHoofBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCBBase(on root: SCNNode) {
        if root.childNode(withName: "htBCBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHoofBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHoofBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
