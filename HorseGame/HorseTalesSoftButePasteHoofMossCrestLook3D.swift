import SceneKit
import UIKit

/// Soft HT SoftButePasteHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButePasteHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFEDBlooms(on: root)
        addFEDStems(on: root)
        addFEDLeaves(on: root)
        addFEDBees(on: root)
        addFEDDew(on: root)
        addFEDGrass(on: root)
        addFEDButterfly(on: root)
        addFEDStone(on: root)
        addFEDSoil(on: root)
        addFEDCloth(on: root)
        addFEDBase(on: root)
        addFEDShadow(on: root)
        polishSoftButePasteHoofMossCrestMaterials(on: root)
    }

    private static func addFEDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFEDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softButePasteHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEDStems(on root: SCNNode) {
        if root.childNode(withName: "htFEDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softButePasteHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFEDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softButePasteHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFEDBees(on root: SCNNode) {
        if root.childNode(withName: "htFEDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softButePasteHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEDDew(on root: SCNNode) {
        if root.childNode(withName: "htFEDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softButePasteHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFEDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFEDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softButePasteHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFEDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFEDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softButePasteHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEDStone(on root: SCNNode) {
        if root.childNode(withName: "htFEDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softButePasteHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFEDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softButePasteHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFEDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softButePasteHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEDBase(on root: SCNNode) {
        if root.childNode(withName: "htFEDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softButePasteHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFEDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softButePasteHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButePasteHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
