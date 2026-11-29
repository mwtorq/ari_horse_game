import SceneKit
import UIKit

/// Soft HT SoftFlaxOilHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlaxOilHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFEVBlooms(on: root)
        addFEVStems(on: root)
        addFEVLeaves(on: root)
        addFEVBees(on: root)
        addFEVDew(on: root)
        addFEVGrass(on: root)
        addFEVButterfly(on: root)
        addFEVStone(on: root)
        addFEVSoil(on: root)
        addFEVCloth(on: root)
        addFEVBase(on: root)
        addFEVShadow(on: root)
        polishSoftFlaxOilHoofMossCrestMaterials(on: root)
    }

    private static func addFEVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFEVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlaxOilHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEVStems(on root: SCNNode) {
        if root.childNode(withName: "htFEVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlaxOilHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFEVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlaxOilHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFEVBees(on root: SCNNode) {
        if root.childNode(withName: "htFEVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlaxOilHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEVDew(on root: SCNNode) {
        if root.childNode(withName: "htFEVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlaxOilHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFEVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFEVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlaxOilHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFEVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFEVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlaxOilHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEVStone(on root: SCNNode) {
        if root.childNode(withName: "htFEVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlaxOilHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFEVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlaxOilHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFEVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlaxOilHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEVBase(on root: SCNNode) {
        if root.childNode(withName: "htFEVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlaxOilHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFEVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlaxOilHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlaxOilHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
