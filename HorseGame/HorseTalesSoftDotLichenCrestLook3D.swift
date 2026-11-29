import SceneKit
import UIKit

/// Soft HT SoftDotLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDotLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDotBlooms(on: root)
        addDotStems(on: root)
        addDotLeaves(on: root)
        addDotBees(on: root)
        addDotDew(on: root)
        addDotGrass(on: root)
        addDotButterfly(on: root)
        addDotStone(on: root)
        addDotSoil(on: root)
        addDotCloth(on: root)
        addDotBase(on: root)
        addDotShadow(on: root)
        polishSoftDotLichenCrestMaterials(on: root)
    }

    private static func addDotBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDotBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDotBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDotLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDotStems(on root: SCNNode) {
        if root.childNode(withName: "htDotStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDotStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDotLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDotLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDotLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDotLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDotLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDotBees(on root: SCNNode) {
        if root.childNode(withName: "htDotBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDotBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDotLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDotDew(on root: SCNNode) {
        if root.childNode(withName: "htDotDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDotDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDotLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDotGrass(on root: SCNNode) {
        if root.childNode(withName: "htDotGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDotGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDotLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDotButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDotButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDotButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDotLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDotStone(on root: SCNNode) {
        if root.childNode(withName: "htDotStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDotStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDotLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDotSoil(on root: SCNNode) {
        if root.childNode(withName: "htDotSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDotSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDotLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDotCloth(on root: SCNNode) {
        if root.childNode(withName: "htDotCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDotCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDotLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDotBase(on root: SCNNode) {
        if root.childNode(withName: "htDotBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDotBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDotLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDotShadow(on root: SCNNode) {
        if root.childNode(withName: "htDotShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDotShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDotLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDotLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
