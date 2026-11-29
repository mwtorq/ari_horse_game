import SceneKit
import UIKit

/// Soft HT SoftScriptLichenFormCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScriptLichenFormCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXsiBlooms(on: root)
        addXsiStems(on: root)
        addXsiLeaves(on: root)
        addXsiBees(on: root)
        addXsiDew(on: root)
        addXsiGrass(on: root)
        addXsiButterfly(on: root)
        addXsiStone(on: root)
        addXsiSoil(on: root)
        addXsiCloth(on: root)
        addXsiBase(on: root)
        addXsiShadow(on: root)
        polishSoftScriptLichenFormCrestMaterials(on: root)
    }

    private static func addXsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softScriptLichenFormCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXsiStems(on root: SCNNode) {
        if root.childNode(withName: "htXsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softScriptLichenFormCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softScriptLichenFormCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXsiBees(on root: SCNNode) {
        if root.childNode(withName: "htXsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softScriptLichenFormCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXsiDew(on root: SCNNode) {
        if root.childNode(withName: "htXsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softScriptLichenFormCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htXsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softScriptLichenFormCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softScriptLichenFormCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXsiStone(on root: SCNNode) {
        if root.childNode(withName: "htXsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softScriptLichenFormCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htXsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScriptLichenFormCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htXsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScriptLichenFormCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXsiBase(on root: SCNNode) {
        if root.childNode(withName: "htXsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScriptLichenFormCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htXsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScriptLichenFormCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScriptLichenFormCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
