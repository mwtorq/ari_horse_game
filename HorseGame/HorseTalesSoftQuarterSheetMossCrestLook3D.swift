import SceneKit
import UIKit

/// Soft HT SoftQuarterSheetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuarterSheetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUDBlooms(on: root)
        addAUDStems(on: root)
        addAUDLeaves(on: root)
        addAUDBees(on: root)
        addAUDDew(on: root)
        addAUDGrass(on: root)
        addAUDButterfly(on: root)
        addAUDStone(on: root)
        addAUDSoil(on: root)
        addAUDCloth(on: root)
        addAUDBase(on: root)
        addAUDShadow(on: root)
        polishSoftQuarterSheetMossCrestMaterials(on: root)
    }

    private static func addAUDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuarterSheetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUDStems(on root: SCNNode) {
        if root.childNode(withName: "htAUDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuarterSheetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuarterSheetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUDBees(on root: SCNNode) {
        if root.childNode(withName: "htAUDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuarterSheetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUDDew(on root: SCNNode) {
        if root.childNode(withName: "htAUDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuarterSheetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUDGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuarterSheetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuarterSheetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUDStone(on root: SCNNode) {
        if root.childNode(withName: "htAUDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuarterSheetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUDSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softQuarterSheetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUDCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softQuarterSheetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUDBase(on root: SCNNode) {
        if root.childNode(withName: "htAUDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softQuarterSheetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUDShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softQuarterSheetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuarterSheetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
