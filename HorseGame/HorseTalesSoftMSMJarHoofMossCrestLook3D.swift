import SceneKit
import UIKit

/// Soft HT SoftMSMJarHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMSMJarHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFEPBlooms(on: root)
        addFEPStems(on: root)
        addFEPLeaves(on: root)
        addFEPBees(on: root)
        addFEPDew(on: root)
        addFEPGrass(on: root)
        addFEPButterfly(on: root)
        addFEPStone(on: root)
        addFEPSoil(on: root)
        addFEPCloth(on: root)
        addFEPBase(on: root)
        addFEPShadow(on: root)
        polishSoftMSMJarHoofMossCrestMaterials(on: root)
    }

    private static func addFEPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFEPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMSMJarHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEPStems(on root: SCNNode) {
        if root.childNode(withName: "htFEPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMSMJarHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFEPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMSMJarHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFEPBees(on root: SCNNode) {
        if root.childNode(withName: "htFEPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMSMJarHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEPDew(on root: SCNNode) {
        if root.childNode(withName: "htFEPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMSMJarHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFEPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFEPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMSMJarHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFEPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFEPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMSMJarHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEPStone(on root: SCNNode) {
        if root.childNode(withName: "htFEPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMSMJarHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFEPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMSMJarHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFEPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMSMJarHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEPBase(on root: SCNNode) {
        if root.childNode(withName: "htFEPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMSMJarHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFEPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMSMJarHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMSMJarHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
