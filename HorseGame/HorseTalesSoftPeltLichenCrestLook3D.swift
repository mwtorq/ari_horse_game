import SceneKit
import UIKit

/// Soft HT SoftPeltLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeltLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBsiBlooms(on: root)
        addBsiStems(on: root)
        addBsiLeaves(on: root)
        addBsiBees(on: root)
        addBsiDew(on: root)
        addBsiGrass(on: root)
        addBsiButterfly(on: root)
        addBsiStone(on: root)
        addBsiSoil(on: root)
        addBsiCloth(on: root)
        addBsiBase(on: root)
        addBsiShadow(on: root)
        polishSoftPeltLichenCrestMaterials(on: root)
    }

    private static func addBsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeltLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsiStems(on root: SCNNode) {
        if root.childNode(withName: "htBsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeltLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeltLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBsiBees(on root: SCNNode) {
        if root.childNode(withName: "htBsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeltLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsiDew(on root: SCNNode) {
        if root.childNode(withName: "htBsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeltLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htBsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeltLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeltLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsiStone(on root: SCNNode) {
        if root.childNode(withName: "htBsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeltLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htBsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeltLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htBsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeltLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsiBase(on root: SCNNode) {
        if root.childNode(withName: "htBsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeltLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htBsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeltLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeltLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
