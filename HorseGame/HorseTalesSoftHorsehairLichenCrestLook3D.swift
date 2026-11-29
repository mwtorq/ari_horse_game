import SceneKit
import UIKit

/// Soft HT SoftHorsehairLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHorsehairLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUsiBlooms(on: root)
        addUsiStems(on: root)
        addUsiLeaves(on: root)
        addUsiBees(on: root)
        addUsiDew(on: root)
        addUsiGrass(on: root)
        addUsiButterfly(on: root)
        addUsiStone(on: root)
        addUsiSoil(on: root)
        addUsiCloth(on: root)
        addUsiBase(on: root)
        addUsiShadow(on: root)
        polishSoftHorsehairLichenCrestMaterials(on: root)
    }

    private static func addUsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHorsehairLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUsiStems(on root: SCNNode) {
        if root.childNode(withName: "htUsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHorsehairLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHorsehairLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUsiBees(on root: SCNNode) {
        if root.childNode(withName: "htUsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHorsehairLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUsiDew(on root: SCNNode) {
        if root.childNode(withName: "htUsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHorsehairLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htUsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHorsehairLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHorsehairLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUsiStone(on root: SCNNode) {
        if root.childNode(withName: "htUsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHorsehairLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htUsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHorsehairLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htUsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHorsehairLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUsiBase(on root: SCNNode) {
        if root.childNode(withName: "htUsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHorsehairLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htUsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHorsehairLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHorsehairLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
