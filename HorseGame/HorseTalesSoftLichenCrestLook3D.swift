import SceneKit
import UIKit

/// Soft HT SoftLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLieBlooms(on: root)
        addLieStems(on: root)
        addLieLeaves(on: root)
        addLieBees(on: root)
        addLieDew(on: root)
        addLieGrass(on: root)
        addLieButterfly(on: root)
        addLieStone(on: root)
        addLieSoil(on: root)
        addLieCloth(on: root)
        addLieBase(on: root)
        addLieShadow(on: root)
        polishSoftLichenCrestMaterials(on: root)
    }

    private static func addLieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLieBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLieStems(on root: SCNNode) {
        if root.childNode(withName: "htLieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLieStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLieLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLieBees(on root: SCNNode) {
        if root.childNode(withName: "htLieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLieBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLieDew(on root: SCNNode) {
        if root.childNode(withName: "htLieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLieDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLieGrass(on root: SCNNode) {
        if root.childNode(withName: "htLieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLieGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLieButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLieStone(on root: SCNNode) {
        if root.childNode(withName: "htLieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLieStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLieSoil(on root: SCNNode) {
        if root.childNode(withName: "htLieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLieSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLieCloth(on root: SCNNode) {
        if root.childNode(withName: "htLieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLieCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLieBase(on root: SCNNode) {
        if root.childNode(withName: "htLieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLieBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLieShadow(on root: SCNNode) {
        if root.childNode(withName: "htLieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLieShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
