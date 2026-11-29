import SceneKit
import UIKit

/// Soft HT SoftJoePyeWeed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJoePyeWeedLook3D {

    static func applyAll(on root: SCNNode) {
        addJwdBlooms(on: root)
        addJwdStems(on: root)
        addJwdLeaves(on: root)
        addJwdBees(on: root)
        addJwdDew(on: root)
        addJwdGrass(on: root)
        addJwdButterfly(on: root)
        addJwdStone(on: root)
        addJwdSoil(on: root)
        addJwdCloth(on: root)
        addJwdBase(on: root)
        addJwdShadow(on: root)
        polishSoftJoePyeWeedMaterials(on: root)
    }

    private static func addJwdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJwdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwdBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softJoePyeWeedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJwdStems(on root: SCNNode) {
        if root.childNode(withName: "htJwdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwdStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softJoePyeWeedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJwdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJwdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwdLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softJoePyeWeedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJwdBees(on root: SCNNode) {
        if root.childNode(withName: "htJwdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwdBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softJoePyeWeedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJwdDew(on root: SCNNode) {
        if root.childNode(withName: "htJwdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwdDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softJoePyeWeedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJwdGrass(on root: SCNNode) {
        if root.childNode(withName: "htJwdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwdGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softJoePyeWeedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJwdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJwdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwdButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softJoePyeWeedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJwdStone(on root: SCNNode) {
        if root.childNode(withName: "htJwdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwdStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softJoePyeWeedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJwdSoil(on root: SCNNode) {
        if root.childNode(withName: "htJwdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwdSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJoePyeWeedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJwdCloth(on root: SCNNode) {
        if root.childNode(withName: "htJwdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwdCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJoePyeWeedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJwdBase(on root: SCNNode) {
        if root.childNode(withName: "htJwdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwdBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJoePyeWeedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJwdShadow(on root: SCNNode) {
        if root.childNode(withName: "htJwdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwdShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJoePyeWeedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJoePyeWeedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
