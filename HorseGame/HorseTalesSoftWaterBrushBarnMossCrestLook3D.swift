import SceneKit
import UIKit

/// Soft HT SoftWaterBrushBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterBrushBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFOBlooms(on: root)
        addFFOStems(on: root)
        addFFOLeaves(on: root)
        addFFOBees(on: root)
        addFFODew(on: root)
        addFFOGrass(on: root)
        addFFOButterfly(on: root)
        addFFOStone(on: root)
        addFFOSoil(on: root)
        addFFOCloth(on: root)
        addFFOBase(on: root)
        addFFOShadow(on: root)
        polishSoftWaterBrushBarnMossCrestMaterials(on: root)
    }

    private static func addFFOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterBrushBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFOStems(on root: SCNNode) {
        if root.childNode(withName: "htFFOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterBrushBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterBrushBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFOBees(on root: SCNNode) {
        if root.childNode(withName: "htFFOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterBrushBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFODew(on root: SCNNode) {
        if root.childNode(withName: "htFFODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterBrushBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterBrushBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterBrushBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFOStone(on root: SCNNode) {
        if root.childNode(withName: "htFFOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterBrushBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWaterBrushBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWaterBrushBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFOBase(on root: SCNNode) {
        if root.childNode(withName: "htFFOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWaterBrushBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWaterBrushBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterBrushBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
