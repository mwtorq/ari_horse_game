import SceneKit
import UIKit

/// Soft HT SoftSolarPanelSmallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSolarPanelSmallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBVBlooms(on: root)
        addEBVStems(on: root)
        addEBVLeaves(on: root)
        addEBVBees(on: root)
        addEBVDew(on: root)
        addEBVGrass(on: root)
        addEBVButterfly(on: root)
        addEBVStone(on: root)
        addEBVSoil(on: root)
        addEBVCloth(on: root)
        addEBVBase(on: root)
        addEBVShadow(on: root)
        polishSoftSolarPanelSmallMossCrestMaterials(on: root)
    }

    private static func addEBVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSolarPanelSmallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBVStems(on root: SCNNode) {
        if root.childNode(withName: "htEBVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSolarPanelSmallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSolarPanelSmallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBVBees(on root: SCNNode) {
        if root.childNode(withName: "htEBVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSolarPanelSmallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBVDew(on root: SCNNode) {
        if root.childNode(withName: "htEBVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSolarPanelSmallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBVGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSolarPanelSmallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSolarPanelSmallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBVStone(on root: SCNNode) {
        if root.childNode(withName: "htEBVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSolarPanelSmallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBVSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSolarPanelSmallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBVCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSolarPanelSmallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBVBase(on root: SCNNode) {
        if root.childNode(withName: "htEBVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSolarPanelSmallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBVShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSolarPanelSmallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSolarPanelSmallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
