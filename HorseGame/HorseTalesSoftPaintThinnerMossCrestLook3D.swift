import SceneKit
import UIKit

/// Soft HT SoftPaintThinnerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaintThinnerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDIPBlooms(on: root)
        addDIPStems(on: root)
        addDIPLeaves(on: root)
        addDIPBees(on: root)
        addDIPDew(on: root)
        addDIPGrass(on: root)
        addDIPButterfly(on: root)
        addDIPStone(on: root)
        addDIPSoil(on: root)
        addDIPCloth(on: root)
        addDIPBase(on: root)
        addDIPShadow(on: root)
        polishSoftPaintThinnerMossCrestMaterials(on: root)
    }

    private static func addDIPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDIPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaintThinnerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIPStems(on root: SCNNode) {
        if root.childNode(withName: "htDIPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaintThinnerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDIPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaintThinnerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDIPBees(on root: SCNNode) {
        if root.childNode(withName: "htDIPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaintThinnerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIPDew(on root: SCNNode) {
        if root.childNode(withName: "htDIPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaintThinnerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDIPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDIPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaintThinnerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDIPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDIPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaintThinnerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIPStone(on root: SCNNode) {
        if root.childNode(withName: "htDIPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaintThinnerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDIPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPaintThinnerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDIPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPaintThinnerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIPBase(on root: SCNNode) {
        if root.childNode(withName: "htDIPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPaintThinnerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDIPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPaintThinnerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaintThinnerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
