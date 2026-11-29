import SceneKit
import UIKit

/// Soft HT SoftIronweed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIronweedLook3D {

    static func applyAll(on root: SCNNode) {
        addIwdBlooms(on: root)
        addIwdStems(on: root)
        addIwdLeaves(on: root)
        addIwdBees(on: root)
        addIwdDew(on: root)
        addIwdGrass(on: root)
        addIwdButterfly(on: root)
        addIwdStone(on: root)
        addIwdSoil(on: root)
        addIwdCloth(on: root)
        addIwdBase(on: root)
        addIwdShadow(on: root)
        polishSoftIronweedMaterials(on: root)
    }

    private static func addIwdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIwdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwdBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softIronweedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIwdStems(on root: SCNNode) {
        if root.childNode(withName: "htIwdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwdStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softIronweedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIwdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIwdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwdLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softIronweedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIwdBees(on root: SCNNode) {
        if root.childNode(withName: "htIwdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwdBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softIronweedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIwdDew(on root: SCNNode) {
        if root.childNode(withName: "htIwdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwdDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softIronweedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIwdGrass(on root: SCNNode) {
        if root.childNode(withName: "htIwdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwdGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softIronweedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIwdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIwdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwdButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softIronweedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIwdStone(on root: SCNNode) {
        if root.childNode(withName: "htIwdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwdStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softIronweedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIwdSoil(on root: SCNNode) {
        if root.childNode(withName: "htIwdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwdSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIronweedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIwdCloth(on root: SCNNode) {
        if root.childNode(withName: "htIwdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwdCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIronweedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIwdBase(on root: SCNNode) {
        if root.childNode(withName: "htIwdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwdBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIronweedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIwdShadow(on root: SCNNode) {
        if root.childNode(withName: "htIwdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwdShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIronweedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIronweedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
