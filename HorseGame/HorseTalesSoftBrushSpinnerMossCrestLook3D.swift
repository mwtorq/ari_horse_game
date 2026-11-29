import SceneKit
import UIKit

/// Soft HT SoftBrushSpinnerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrushSpinnerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDINBlooms(on: root)
        addDINStems(on: root)
        addDINLeaves(on: root)
        addDINBees(on: root)
        addDINDew(on: root)
        addDINGrass(on: root)
        addDINButterfly(on: root)
        addDINStone(on: root)
        addDINSoil(on: root)
        addDINCloth(on: root)
        addDINBase(on: root)
        addDINShadow(on: root)
        polishSoftBrushSpinnerMossCrestMaterials(on: root)
    }

    private static func addDINBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDINBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDINBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrushSpinnerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDINStems(on root: SCNNode) {
        if root.childNode(withName: "htDINStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDINStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrushSpinnerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDINLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDINLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDINLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrushSpinnerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDINBees(on root: SCNNode) {
        if root.childNode(withName: "htDINBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDINBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrushSpinnerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDINDew(on root: SCNNode) {
        if root.childNode(withName: "htDINDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDINDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrushSpinnerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDINGrass(on root: SCNNode) {
        if root.childNode(withName: "htDINGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDINGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrushSpinnerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDINButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDINButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDINButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrushSpinnerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDINStone(on root: SCNNode) {
        if root.childNode(withName: "htDINStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDINStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrushSpinnerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDINSoil(on root: SCNNode) {
        if root.childNode(withName: "htDINSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDINSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBrushSpinnerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDINCloth(on root: SCNNode) {
        if root.childNode(withName: "htDINCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDINCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBrushSpinnerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDINBase(on root: SCNNode) {
        if root.childNode(withName: "htDINBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDINBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBrushSpinnerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDINShadow(on root: SCNNode) {
        if root.childNode(withName: "htDINShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDINShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBrushSpinnerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrushSpinnerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
