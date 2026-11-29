import SceneKit
import UIKit

/// Soft HT SoftCarbonBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarbonBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCDBlooms(on: root)
        addFCDStems(on: root)
        addFCDLeaves(on: root)
        addFCDBees(on: root)
        addFCDDew(on: root)
        addFCDGrass(on: root)
        addFCDButterfly(on: root)
        addFCDStone(on: root)
        addFCDSoil(on: root)
        addFCDCloth(on: root)
        addFCDBase(on: root)
        addFCDShadow(on: root)
        polishSoftCarbonBootHoofMossCrestMaterials(on: root)
    }

    private static func addFCDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarbonBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCDStems(on root: SCNNode) {
        if root.childNode(withName: "htFCDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarbonBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarbonBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCDBees(on root: SCNNode) {
        if root.childNode(withName: "htFCDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarbonBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCDDew(on root: SCNNode) {
        if root.childNode(withName: "htFCDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarbonBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarbonBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarbonBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCDStone(on root: SCNNode) {
        if root.childNode(withName: "htFCDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarbonBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCarbonBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCarbonBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCDBase(on root: SCNNode) {
        if root.childNode(withName: "htFCDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCarbonBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCarbonBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarbonBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
