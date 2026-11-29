import SceneKit
import UIKit

/// Soft HT SoftShrubLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShrubLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRsiBlooms(on: root)
        addRsiStems(on: root)
        addRsiLeaves(on: root)
        addRsiBees(on: root)
        addRsiDew(on: root)
        addRsiGrass(on: root)
        addRsiButterfly(on: root)
        addRsiStone(on: root)
        addRsiSoil(on: root)
        addRsiCloth(on: root)
        addRsiBase(on: root)
        addRsiShadow(on: root)
        polishSoftShrubLichenCrestMaterials(on: root)
    }

    private static func addRsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShrubLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRsiStems(on root: SCNNode) {
        if root.childNode(withName: "htRsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShrubLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShrubLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRsiBees(on root: SCNNode) {
        if root.childNode(withName: "htRsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShrubLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRsiDew(on root: SCNNode) {
        if root.childNode(withName: "htRsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShrubLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htRsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShrubLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShrubLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRsiStone(on root: SCNNode) {
        if root.childNode(withName: "htRsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShrubLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htRsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShrubLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htRsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShrubLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRsiBase(on root: SCNNode) {
        if root.childNode(withName: "htRsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShrubLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htRsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShrubLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShrubLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
