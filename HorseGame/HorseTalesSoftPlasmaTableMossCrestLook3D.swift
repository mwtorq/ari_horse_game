import SceneKit
import UIKit

/// Soft HT SoftPlasmaTableMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlasmaTableMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWPBlooms(on: root)
        addEWPStems(on: root)
        addEWPLeaves(on: root)
        addEWPBees(on: root)
        addEWPDew(on: root)
        addEWPGrass(on: root)
        addEWPButterfly(on: root)
        addEWPStone(on: root)
        addEWPSoil(on: root)
        addEWPCloth(on: root)
        addEWPBase(on: root)
        addEWPShadow(on: root)
        polishSoftPlasmaTableMossCrestMaterials(on: root)
    }

    private static func addEWPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlasmaTableMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWPStems(on root: SCNNode) {
        if root.childNode(withName: "htEWPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlasmaTableMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlasmaTableMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWPBees(on root: SCNNode) {
        if root.childNode(withName: "htEWPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlasmaTableMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWPDew(on root: SCNNode) {
        if root.childNode(withName: "htEWPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlasmaTableMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWPGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlasmaTableMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlasmaTableMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWPStone(on root: SCNNode) {
        if root.childNode(withName: "htEWPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlasmaTableMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWPSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPlasmaTableMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWPCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPlasmaTableMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWPBase(on root: SCNNode) {
        if root.childNode(withName: "htEWPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPlasmaTableMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWPShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPlasmaTableMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlasmaTableMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
