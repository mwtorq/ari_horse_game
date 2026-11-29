import SceneKit
import UIKit

/// Soft HT SoftHayloftMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUquBlooms(on: root)
        addUquStems(on: root)
        addUquLeaves(on: root)
        addUquBees(on: root)
        addUquDew(on: root)
        addUquGrass(on: root)
        addUquButterfly(on: root)
        addUquStone(on: root)
        addUquSoil(on: root)
        addUquCloth(on: root)
        addUquBase(on: root)
        addUquShadow(on: root)
        polishSoftHayloftMossCrestMaterials(on: root)
    }

    private static func addUquBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUquBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUquBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUquStems(on root: SCNNode) {
        if root.childNode(withName: "htUquStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUquStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUquLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUquLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUquLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUquBees(on root: SCNNode) {
        if root.childNode(withName: "htUquBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUquBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUquDew(on root: SCNNode) {
        if root.childNode(withName: "htUquDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUquDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUquGrass(on root: SCNNode) {
        if root.childNode(withName: "htUquGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUquGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUquButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUquButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUquButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUquStone(on root: SCNNode) {
        if root.childNode(withName: "htUquStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUquStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUquSoil(on root: SCNNode) {
        if root.childNode(withName: "htUquSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUquSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHayloftMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUquCloth(on root: SCNNode) {
        if root.childNode(withName: "htUquCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUquCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHayloftMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUquBase(on root: SCNNode) {
        if root.childNode(withName: "htUquBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUquBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHayloftMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUquShadow(on root: SCNNode) {
        if root.childNode(withName: "htUquShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUquShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHayloftMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
