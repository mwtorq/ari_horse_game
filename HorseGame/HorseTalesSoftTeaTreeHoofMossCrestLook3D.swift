import SceneKit
import UIKit

/// Soft HT SoftTeaTreeHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeaTreeHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDPBlooms(on: root)
        addFDPStems(on: root)
        addFDPLeaves(on: root)
        addFDPBees(on: root)
        addFDPDew(on: root)
        addFDPGrass(on: root)
        addFDPButterfly(on: root)
        addFDPStone(on: root)
        addFDPSoil(on: root)
        addFDPCloth(on: root)
        addFDPBase(on: root)
        addFDPShadow(on: root)
        polishSoftTeaTreeHoofMossCrestMaterials(on: root)
    }

    private static func addFDPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeaTreeHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDPStems(on root: SCNNode) {
        if root.childNode(withName: "htFDPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeaTreeHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeaTreeHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDPBees(on root: SCNNode) {
        if root.childNode(withName: "htFDPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeaTreeHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDPDew(on root: SCNNode) {
        if root.childNode(withName: "htFDPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeaTreeHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeaTreeHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeaTreeHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDPStone(on root: SCNNode) {
        if root.childNode(withName: "htFDPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeaTreeHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTeaTreeHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTeaTreeHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDPBase(on root: SCNNode) {
        if root.childNode(withName: "htFDPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTeaTreeHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTeaTreeHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeaTreeHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
