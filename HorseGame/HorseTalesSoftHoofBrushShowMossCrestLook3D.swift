import SceneKit
import UIKit

/// Soft HT SoftHoofBrushShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofBrushShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGAMBlooms(on: root)
        addGAMStems(on: root)
        addGAMLeaves(on: root)
        addGAMBees(on: root)
        addGAMDew(on: root)
        addGAMGrass(on: root)
        addGAMButterfly(on: root)
        addGAMStone(on: root)
        addGAMSoil(on: root)
        addGAMCloth(on: root)
        addGAMBase(on: root)
        addGAMShadow(on: root)
        polishSoftHoofBrushShowMossCrestMaterials(on: root)
    }

    private static func addGAMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGAMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofBrushShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAMStems(on root: SCNNode) {
        if root.childNode(withName: "htGAMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofBrushShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGAMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofBrushShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGAMBees(on root: SCNNode) {
        if root.childNode(withName: "htGAMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofBrushShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAMDew(on root: SCNNode) {
        if root.childNode(withName: "htGAMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofBrushShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGAMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGAMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofBrushShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGAMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGAMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofBrushShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAMStone(on root: SCNNode) {
        if root.childNode(withName: "htGAMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofBrushShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGAMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoofBrushShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGAMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoofBrushShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAMBase(on root: SCNNode) {
        if root.childNode(withName: "htGAMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoofBrushShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGAMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoofBrushShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofBrushShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
