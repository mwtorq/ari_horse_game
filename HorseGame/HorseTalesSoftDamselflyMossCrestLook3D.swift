import SceneKit
import UIKit

/// Soft HT SoftDamselflyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDamselflyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJbpBlooms(on: root)
        addJbpStems(on: root)
        addJbpLeaves(on: root)
        addJbpBees(on: root)
        addJbpDew(on: root)
        addJbpGrass(on: root)
        addJbpButterfly(on: root)
        addJbpStone(on: root)
        addJbpSoil(on: root)
        addJbpCloth(on: root)
        addJbpBase(on: root)
        addJbpShadow(on: root)
        polishSoftDamselflyMossCrestMaterials(on: root)
    }

    private static func addJbpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJbpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbpBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDamselflyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJbpStems(on root: SCNNode) {
        if root.childNode(withName: "htJbpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbpStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDamselflyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJbpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJbpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbpLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDamselflyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJbpBees(on root: SCNNode) {
        if root.childNode(withName: "htJbpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbpBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDamselflyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJbpDew(on root: SCNNode) {
        if root.childNode(withName: "htJbpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbpDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDamselflyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJbpGrass(on root: SCNNode) {
        if root.childNode(withName: "htJbpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbpGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDamselflyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJbpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJbpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbpButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDamselflyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJbpStone(on root: SCNNode) {
        if root.childNode(withName: "htJbpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbpStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDamselflyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJbpSoil(on root: SCNNode) {
        if root.childNode(withName: "htJbpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbpSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDamselflyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJbpCloth(on root: SCNNode) {
        if root.childNode(withName: "htJbpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbpCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDamselflyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJbpBase(on root: SCNNode) {
        if root.childNode(withName: "htJbpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbpBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDamselflyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJbpShadow(on root: SCNNode) {
        if root.childNode(withName: "htJbpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbpShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDamselflyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDamselflyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
