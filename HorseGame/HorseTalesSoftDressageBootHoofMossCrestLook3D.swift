import SceneKit
import UIKit

/// Soft HT SoftDressageBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDressageBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCRBlooms(on: root)
        addFCRStems(on: root)
        addFCRLeaves(on: root)
        addFCRBees(on: root)
        addFCRDew(on: root)
        addFCRGrass(on: root)
        addFCRButterfly(on: root)
        addFCRStone(on: root)
        addFCRSoil(on: root)
        addFCRCloth(on: root)
        addFCRBase(on: root)
        addFCRShadow(on: root)
        polishSoftDressageBootHoofMossCrestMaterials(on: root)
    }

    private static func addFCRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDressageBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCRStems(on root: SCNNode) {
        if root.childNode(withName: "htFCRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDressageBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDressageBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCRBees(on root: SCNNode) {
        if root.childNode(withName: "htFCRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDressageBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCRDew(on root: SCNNode) {
        if root.childNode(withName: "htFCRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDressageBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDressageBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDressageBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCRStone(on root: SCNNode) {
        if root.childNode(withName: "htFCRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDressageBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDressageBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDressageBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCRBase(on root: SCNNode) {
        if root.childNode(withName: "htFCRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDressageBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDressageBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDressageBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
