import SceneKit
import UIKit

/// Soft HT SoftWicketGateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWicketGateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPYBlooms(on: root)
        addAPYStems(on: root)
        addAPYLeaves(on: root)
        addAPYBees(on: root)
        addAPYDew(on: root)
        addAPYGrass(on: root)
        addAPYButterfly(on: root)
        addAPYStone(on: root)
        addAPYSoil(on: root)
        addAPYCloth(on: root)
        addAPYBase(on: root)
        addAPYShadow(on: root)
        polishSoftWicketGateMossCrestMaterials(on: root)
    }

    private static func addAPYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWicketGateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPYStems(on root: SCNNode) {
        if root.childNode(withName: "htAPYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWicketGateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWicketGateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPYBees(on root: SCNNode) {
        if root.childNode(withName: "htAPYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWicketGateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPYDew(on root: SCNNode) {
        if root.childNode(withName: "htAPYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWicketGateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPYGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWicketGateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWicketGateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPYStone(on root: SCNNode) {
        if root.childNode(withName: "htAPYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWicketGateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPYSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWicketGateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPYCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWicketGateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPYBase(on root: SCNNode) {
        if root.childNode(withName: "htAPYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWicketGateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPYShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWicketGateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWicketGateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
