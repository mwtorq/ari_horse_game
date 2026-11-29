import SceneKit
import UIKit

/// Soft HT SoftHoofBrushBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofBrushBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFNBlooms(on: root)
        addFFNStems(on: root)
        addFFNLeaves(on: root)
        addFFNBees(on: root)
        addFFNDew(on: root)
        addFFNGrass(on: root)
        addFFNButterfly(on: root)
        addFFNStone(on: root)
        addFFNSoil(on: root)
        addFFNCloth(on: root)
        addFFNBase(on: root)
        addFFNShadow(on: root)
        polishSoftHoofBrushBarnMossCrestMaterials(on: root)
    }

    private static func addFFNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofBrushBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFNStems(on root: SCNNode) {
        if root.childNode(withName: "htFFNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofBrushBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofBrushBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFNBees(on root: SCNNode) {
        if root.childNode(withName: "htFFNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofBrushBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFNDew(on root: SCNNode) {
        if root.childNode(withName: "htFFNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofBrushBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofBrushBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofBrushBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFNStone(on root: SCNNode) {
        if root.childNode(withName: "htFFNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofBrushBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHoofBrushBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHoofBrushBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFNBase(on root: SCNNode) {
        if root.childNode(withName: "htFFNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHoofBrushBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHoofBrushBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofBrushBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
