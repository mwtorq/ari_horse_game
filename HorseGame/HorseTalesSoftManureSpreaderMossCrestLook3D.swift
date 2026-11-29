import SceneKit
import UIKit

/// Soft HT SoftManureSpreaderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureSpreaderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCAQBlooms(on: root)
        addCAQStems(on: root)
        addCAQLeaves(on: root)
        addCAQBees(on: root)
        addCAQDew(on: root)
        addCAQGrass(on: root)
        addCAQButterfly(on: root)
        addCAQStone(on: root)
        addCAQSoil(on: root)
        addCAQCloth(on: root)
        addCAQBase(on: root)
        addCAQShadow(on: root)
        polishSoftManureSpreaderMossCrestMaterials(on: root)
    }

    private static func addCAQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCAQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureSpreaderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAQStems(on root: SCNNode) {
        if root.childNode(withName: "htCAQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureSpreaderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCAQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureSpreaderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCAQBees(on root: SCNNode) {
        if root.childNode(withName: "htCAQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureSpreaderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAQDew(on root: SCNNode) {
        if root.childNode(withName: "htCAQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureSpreaderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCAQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCAQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureSpreaderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCAQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCAQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureSpreaderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAQStone(on root: SCNNode) {
        if root.childNode(withName: "htCAQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureSpreaderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCAQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManureSpreaderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCAQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManureSpreaderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAQBase(on root: SCNNode) {
        if root.childNode(withName: "htCAQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManureSpreaderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCAQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManureSpreaderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureSpreaderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
