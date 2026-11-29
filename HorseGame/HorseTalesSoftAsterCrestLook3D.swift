import SceneKit
import UIKit

/// Soft HT SoftAsterCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAsterCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAscBlooms(on: root)
        addAscStems(on: root)
        addAscLeaves(on: root)
        addAscBees(on: root)
        addAscDew(on: root)
        addAscGrass(on: root)
        addAscButterfly(on: root)
        addAscStone(on: root)
        addAscSoil(on: root)
        addAscCloth(on: root)
        addAscBase(on: root)
        addAscShadow(on: root)
        polishSoftAsterCrestMaterials(on: root)
    }

    private static func addAscBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAscBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAscBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAsterCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAscStems(on root: SCNNode) {
        if root.childNode(withName: "htAscStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAscStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAsterCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAscLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAscLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAscLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAsterCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAscBees(on root: SCNNode) {
        if root.childNode(withName: "htAscBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAscBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAsterCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAscDew(on root: SCNNode) {
        if root.childNode(withName: "htAscDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAscDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAsterCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAscGrass(on root: SCNNode) {
        if root.childNode(withName: "htAscGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAscGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAsterCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAscButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAscButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAscButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAsterCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAscStone(on root: SCNNode) {
        if root.childNode(withName: "htAscStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAscStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAsterCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAscSoil(on root: SCNNode) {
        if root.childNode(withName: "htAscSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAscSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAsterCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAscCloth(on root: SCNNode) {
        if root.childNode(withName: "htAscCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAscCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAsterCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAscBase(on root: SCNNode) {
        if root.childNode(withName: "htAscBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAscBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAsterCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAscShadow(on root: SCNNode) {
        if root.childNode(withName: "htAscShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAscShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAsterCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAsterCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
