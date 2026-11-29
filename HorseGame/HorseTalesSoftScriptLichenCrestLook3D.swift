import SceneKit
import UIKit

/// Soft HT SoftScriptLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScriptLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addScxBlooms(on: root)
        addScxStems(on: root)
        addScxLeaves(on: root)
        addScxBees(on: root)
        addScxDew(on: root)
        addScxGrass(on: root)
        addScxButterfly(on: root)
        addScxStone(on: root)
        addScxSoil(on: root)
        addScxCloth(on: root)
        addScxBase(on: root)
        addScxShadow(on: root)
        polishSoftScriptLichenCrestMaterials(on: root)
    }

    private static func addScxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htScxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScxBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softScriptLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScxStems(on root: SCNNode) {
        if root.childNode(withName: "htScxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScxStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softScriptLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htScxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScxLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softScriptLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addScxBees(on root: SCNNode) {
        if root.childNode(withName: "htScxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScxBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softScriptLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScxDew(on root: SCNNode) {
        if root.childNode(withName: "htScxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScxDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softScriptLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addScxGrass(on root: SCNNode) {
        if root.childNode(withName: "htScxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScxGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softScriptLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addScxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htScxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScxButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softScriptLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScxStone(on root: SCNNode) {
        if root.childNode(withName: "htScxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScxStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softScriptLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScxSoil(on root: SCNNode) {
        if root.childNode(withName: "htScxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScxSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScriptLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScxCloth(on root: SCNNode) {
        if root.childNode(withName: "htScxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScxCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScriptLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScxBase(on root: SCNNode) {
        if root.childNode(withName: "htScxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScxBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScriptLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScxShadow(on root: SCNNode) {
        if root.childNode(withName: "htScxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScxShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScriptLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScriptLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
