import SceneKit
import UIKit

/// Soft HT SoftCoconutOilHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoconutOilHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFEXBlooms(on: root)
        addFEXStems(on: root)
        addFEXLeaves(on: root)
        addFEXBees(on: root)
        addFEXDew(on: root)
        addFEXGrass(on: root)
        addFEXButterfly(on: root)
        addFEXStone(on: root)
        addFEXSoil(on: root)
        addFEXCloth(on: root)
        addFEXBase(on: root)
        addFEXShadow(on: root)
        polishSoftCoconutOilHoofMossCrestMaterials(on: root)
    }

    private static func addFEXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFEXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoconutOilHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEXStems(on root: SCNNode) {
        if root.childNode(withName: "htFEXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoconutOilHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFEXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoconutOilHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFEXBees(on root: SCNNode) {
        if root.childNode(withName: "htFEXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoconutOilHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEXDew(on root: SCNNode) {
        if root.childNode(withName: "htFEXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoconutOilHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFEXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFEXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoconutOilHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFEXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFEXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoconutOilHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEXStone(on root: SCNNode) {
        if root.childNode(withName: "htFEXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoconutOilHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFEXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoconutOilHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFEXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoconutOilHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEXBase(on root: SCNNode) {
        if root.childNode(withName: "htFEXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoconutOilHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFEXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoconutOilHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoconutOilHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
