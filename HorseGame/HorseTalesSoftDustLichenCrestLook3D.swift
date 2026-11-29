import SceneKit
import UIKit

/// Soft HT SoftDustLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDustLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDutBlooms(on: root)
        addDutStems(on: root)
        addDutLeaves(on: root)
        addDutBees(on: root)
        addDutDew(on: root)
        addDutGrass(on: root)
        addDutButterfly(on: root)
        addDutStone(on: root)
        addDutSoil(on: root)
        addDutCloth(on: root)
        addDutBase(on: root)
        addDutShadow(on: root)
        polishSoftDustLichenCrestMaterials(on: root)
    }

    private static func addDutBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDutBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDutBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDustLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDutStems(on root: SCNNode) {
        if root.childNode(withName: "htDutStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDutStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDustLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDutLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDutLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDutLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDustLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDutBees(on root: SCNNode) {
        if root.childNode(withName: "htDutBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDutBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDustLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDutDew(on root: SCNNode) {
        if root.childNode(withName: "htDutDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDutDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDustLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDutGrass(on root: SCNNode) {
        if root.childNode(withName: "htDutGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDutGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDustLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDutButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDutButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDutButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDustLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDutStone(on root: SCNNode) {
        if root.childNode(withName: "htDutStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDutStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDustLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDutSoil(on root: SCNNode) {
        if root.childNode(withName: "htDutSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDutSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDustLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDutCloth(on root: SCNNode) {
        if root.childNode(withName: "htDutCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDutCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDustLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDutBase(on root: SCNNode) {
        if root.childNode(withName: "htDutBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDutBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDustLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDutShadow(on root: SCNNode) {
        if root.childNode(withName: "htDutShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDutShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDustLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDustLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
