import SceneKit
import UIKit

/// Soft HT SoftXCBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftXCBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCPBlooms(on: root)
        addFCPStems(on: root)
        addFCPLeaves(on: root)
        addFCPBees(on: root)
        addFCPDew(on: root)
        addFCPGrass(on: root)
        addFCPButterfly(on: root)
        addFCPStone(on: root)
        addFCPSoil(on: root)
        addFCPCloth(on: root)
        addFCPBase(on: root)
        addFCPShadow(on: root)
        polishSoftXCBootHoofMossCrestMaterials(on: root)
    }

    private static func addFCPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softXCBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCPStems(on root: SCNNode) {
        if root.childNode(withName: "htFCPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softXCBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softXCBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCPBees(on root: SCNNode) {
        if root.childNode(withName: "htFCPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softXCBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCPDew(on root: SCNNode) {
        if root.childNode(withName: "htFCPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softXCBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softXCBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softXCBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCPStone(on root: SCNNode) {
        if root.childNode(withName: "htFCPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softXCBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softXCBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softXCBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCPBase(on root: SCNNode) {
        if root.childNode(withName: "htFCPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softXCBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softXCBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftXCBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
