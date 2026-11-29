import SceneKit
import UIKit

/// Soft HT SoftArnicaGelHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArnicaGelHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDDBlooms(on: root)
        addFDDStems(on: root)
        addFDDLeaves(on: root)
        addFDDBees(on: root)
        addFDDDew(on: root)
        addFDDGrass(on: root)
        addFDDButterfly(on: root)
        addFDDStone(on: root)
        addFDDSoil(on: root)
        addFDDCloth(on: root)
        addFDDBase(on: root)
        addFDDShadow(on: root)
        polishSoftArnicaGelHoofMossCrestMaterials(on: root)
    }

    private static func addFDDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softArnicaGelHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDDStems(on root: SCNNode) {
        if root.childNode(withName: "htFDDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softArnicaGelHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softArnicaGelHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDDBees(on root: SCNNode) {
        if root.childNode(withName: "htFDDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softArnicaGelHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDDDew(on root: SCNNode) {
        if root.childNode(withName: "htFDDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softArnicaGelHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softArnicaGelHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softArnicaGelHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDDStone(on root: SCNNode) {
        if root.childNode(withName: "htFDDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softArnicaGelHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softArnicaGelHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softArnicaGelHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDDBase(on root: SCNNode) {
        if root.childNode(withName: "htFDDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softArnicaGelHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softArnicaGelHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArnicaGelHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
