import SceneKit
import UIKit

/// Soft HT SoftRosebudTipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosebudTipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWVBlooms(on: root)
        addEWVStems(on: root)
        addEWVLeaves(on: root)
        addEWVBees(on: root)
        addEWVDew(on: root)
        addEWVGrass(on: root)
        addEWVButterfly(on: root)
        addEWVStone(on: root)
        addEWVSoil(on: root)
        addEWVCloth(on: root)
        addEWVBase(on: root)
        addEWVShadow(on: root)
        polishSoftRosebudTipMossCrestMaterials(on: root)
    }

    private static func addEWVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosebudTipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWVStems(on root: SCNNode) {
        if root.childNode(withName: "htEWVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosebudTipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosebudTipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWVBees(on root: SCNNode) {
        if root.childNode(withName: "htEWVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosebudTipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWVDew(on root: SCNNode) {
        if root.childNode(withName: "htEWVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosebudTipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWVGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosebudTipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosebudTipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWVStone(on root: SCNNode) {
        if root.childNode(withName: "htEWVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosebudTipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWVSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosebudTipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWVCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosebudTipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWVBase(on root: SCNNode) {
        if root.childNode(withName: "htEWVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosebudTipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWVShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosebudTipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosebudTipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
