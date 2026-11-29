import SceneKit
import UIKit

/// Soft HT SoftDevilMatchstickCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDevilMatchstickCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNsiBlooms(on: root)
        addNsiStems(on: root)
        addNsiLeaves(on: root)
        addNsiBees(on: root)
        addNsiDew(on: root)
        addNsiGrass(on: root)
        addNsiButterfly(on: root)
        addNsiStone(on: root)
        addNsiSoil(on: root)
        addNsiCloth(on: root)
        addNsiBase(on: root)
        addNsiShadow(on: root)
        polishSoftDevilMatchstickCrestMaterials(on: root)
    }

    private static func addNsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDevilMatchstickCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNsiStems(on root: SCNNode) {
        if root.childNode(withName: "htNsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDevilMatchstickCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDevilMatchstickCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNsiBees(on root: SCNNode) {
        if root.childNode(withName: "htNsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDevilMatchstickCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNsiDew(on root: SCNNode) {
        if root.childNode(withName: "htNsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDevilMatchstickCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htNsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDevilMatchstickCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDevilMatchstickCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNsiStone(on root: SCNNode) {
        if root.childNode(withName: "htNsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDevilMatchstickCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htNsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDevilMatchstickCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htNsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDevilMatchstickCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNsiBase(on root: SCNNode) {
        if root.childNode(withName: "htNsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDevilMatchstickCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htNsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDevilMatchstickCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDevilMatchstickCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
