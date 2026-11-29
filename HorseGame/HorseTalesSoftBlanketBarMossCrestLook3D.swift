import SceneKit
import UIKit

/// Soft HT SoftBlanketBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCquBlooms(on: root)
        addCquStems(on: root)
        addCquLeaves(on: root)
        addCquBees(on: root)
        addCquDew(on: root)
        addCquGrass(on: root)
        addCquButterfly(on: root)
        addCquStone(on: root)
        addCquSoil(on: root)
        addCquCloth(on: root)
        addCquBase(on: root)
        addCquShadow(on: root)
        polishSoftBlanketBarMossCrestMaterials(on: root)
    }

    private static func addCquBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCquBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCquBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCquStems(on root: SCNNode) {
        if root.childNode(withName: "htCquStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCquStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCquLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCquLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCquLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCquBees(on root: SCNNode) {
        if root.childNode(withName: "htCquBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCquBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCquDew(on root: SCNNode) {
        if root.childNode(withName: "htCquDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCquDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCquGrass(on root: SCNNode) {
        if root.childNode(withName: "htCquGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCquGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCquButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCquButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCquButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCquStone(on root: SCNNode) {
        if root.childNode(withName: "htCquStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCquStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCquSoil(on root: SCNNode) {
        if root.childNode(withName: "htCquSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCquSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBlanketBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCquCloth(on root: SCNNode) {
        if root.childNode(withName: "htCquCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCquCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBlanketBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCquBase(on root: SCNNode) {
        if root.childNode(withName: "htCquBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCquBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBlanketBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCquShadow(on root: SCNNode) {
        if root.childNode(withName: "htCquShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCquShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBlanketBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
