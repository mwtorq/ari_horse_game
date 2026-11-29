import SceneKit
import UIKit

/// Soft HT SoftSnaffleBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSnaffleBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWPBlooms(on: root)
        addAWPStems(on: root)
        addAWPLeaves(on: root)
        addAWPBees(on: root)
        addAWPDew(on: root)
        addAWPGrass(on: root)
        addAWPButterfly(on: root)
        addAWPStone(on: root)
        addAWPSoil(on: root)
        addAWPCloth(on: root)
        addAWPBase(on: root)
        addAWPShadow(on: root)
        polishSoftSnaffleBitMossCrestMaterials(on: root)
    }

    private static func addAWPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSnaffleBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWPStems(on root: SCNNode) {
        if root.childNode(withName: "htAWPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSnaffleBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSnaffleBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWPBees(on root: SCNNode) {
        if root.childNode(withName: "htAWPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSnaffleBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWPDew(on root: SCNNode) {
        if root.childNode(withName: "htAWPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSnaffleBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWPGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSnaffleBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSnaffleBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWPStone(on root: SCNNode) {
        if root.childNode(withName: "htAWPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSnaffleBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWPSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSnaffleBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWPCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSnaffleBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWPBase(on root: SCNNode) {
        if root.childNode(withName: "htAWPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSnaffleBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWPShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSnaffleBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSnaffleBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
