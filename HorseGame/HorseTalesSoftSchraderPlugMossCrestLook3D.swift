import SceneKit
import UIKit

/// Soft HT SoftSchraderPlugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSchraderPlugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENPBlooms(on: root)
        addENPStems(on: root)
        addENPLeaves(on: root)
        addENPBees(on: root)
        addENPDew(on: root)
        addENPGrass(on: root)
        addENPButterfly(on: root)
        addENPStone(on: root)
        addENPSoil(on: root)
        addENPCloth(on: root)
        addENPBase(on: root)
        addENPShadow(on: root)
        polishSoftSchraderPlugMossCrestMaterials(on: root)
    }

    private static func addENPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSchraderPlugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENPStems(on root: SCNNode) {
        if root.childNode(withName: "htENPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSchraderPlugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSchraderPlugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENPBees(on root: SCNNode) {
        if root.childNode(withName: "htENPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSchraderPlugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENPDew(on root: SCNNode) {
        if root.childNode(withName: "htENPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSchraderPlugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENPGrass(on root: SCNNode) {
        if root.childNode(withName: "htENPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSchraderPlugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSchraderPlugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENPStone(on root: SCNNode) {
        if root.childNode(withName: "htENPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSchraderPlugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENPSoil(on root: SCNNode) {
        if root.childNode(withName: "htENPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSchraderPlugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENPCloth(on root: SCNNode) {
        if root.childNode(withName: "htENPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSchraderPlugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENPBase(on root: SCNNode) {
        if root.childNode(withName: "htENPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSchraderPlugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENPShadow(on root: SCNNode) {
        if root.childNode(withName: "htENPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSchraderPlugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSchraderPlugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
