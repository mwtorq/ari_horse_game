import SceneKit
import UIKit

/// Soft HT SoftShieldLichenFormCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldLichenFormCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYsiBlooms(on: root)
        addYsiStems(on: root)
        addYsiLeaves(on: root)
        addYsiBees(on: root)
        addYsiDew(on: root)
        addYsiGrass(on: root)
        addYsiButterfly(on: root)
        addYsiStone(on: root)
        addYsiSoil(on: root)
        addYsiCloth(on: root)
        addYsiBase(on: root)
        addYsiShadow(on: root)
        polishSoftShieldLichenFormCrestMaterials(on: root)
    }

    private static func addYsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldLichenFormCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYsiStems(on root: SCNNode) {
        if root.childNode(withName: "htYsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldLichenFormCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldLichenFormCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYsiBees(on root: SCNNode) {
        if root.childNode(withName: "htYsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldLichenFormCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYsiDew(on root: SCNNode) {
        if root.childNode(withName: "htYsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldLichenFormCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htYsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldLichenFormCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldLichenFormCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYsiStone(on root: SCNNode) {
        if root.childNode(withName: "htYsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldLichenFormCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htYsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShieldLichenFormCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htYsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShieldLichenFormCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYsiBase(on root: SCNNode) {
        if root.childNode(withName: "htYsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShieldLichenFormCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htYsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShieldLichenFormCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldLichenFormCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
