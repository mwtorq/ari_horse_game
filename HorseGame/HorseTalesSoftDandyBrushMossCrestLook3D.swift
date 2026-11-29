import SceneKit
import UIKit

/// Soft HT SoftDandyBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDandyBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATVBlooms(on: root)
        addATVStems(on: root)
        addATVLeaves(on: root)
        addATVBees(on: root)
        addATVDew(on: root)
        addATVGrass(on: root)
        addATVButterfly(on: root)
        addATVStone(on: root)
        addATVSoil(on: root)
        addATVCloth(on: root)
        addATVBase(on: root)
        addATVShadow(on: root)
        polishSoftDandyBrushMossCrestMaterials(on: root)
    }

    private static func addATVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDandyBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATVStems(on root: SCNNode) {
        if root.childNode(withName: "htATVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDandyBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDandyBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATVBees(on root: SCNNode) {
        if root.childNode(withName: "htATVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDandyBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATVDew(on root: SCNNode) {
        if root.childNode(withName: "htATVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDandyBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATVGrass(on root: SCNNode) {
        if root.childNode(withName: "htATVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDandyBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDandyBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATVStone(on root: SCNNode) {
        if root.childNode(withName: "htATVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDandyBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATVSoil(on root: SCNNode) {
        if root.childNode(withName: "htATVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDandyBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATVCloth(on root: SCNNode) {
        if root.childNode(withName: "htATVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDandyBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATVBase(on root: SCNNode) {
        if root.childNode(withName: "htATVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDandyBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATVShadow(on root: SCNNode) {
        if root.childNode(withName: "htATVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDandyBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDandyBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
