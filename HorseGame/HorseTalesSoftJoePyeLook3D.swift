import SceneKit
import UIKit

/// Soft HT SoftJoePye accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJoePyeLook3D {

    static func applyAll(on root: SCNNode) {
        addJpyBlooms(on: root)
        addJpyStems(on: root)
        addJpyLeaves(on: root)
        addJpyBees(on: root)
        addJpyDew(on: root)
        addJpyGrass(on: root)
        addJpyButterfly(on: root)
        addJpyStone(on: root)
        addJpySoil(on: root)
        addJpyCloth(on: root)
        addJpyBase(on: root)
        addJpyShadow(on: root)
        polishSoftJoePyeMaterials(on: root)
    }

    private static func addJpyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJpyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpyBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softJoePyeBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJpyStems(on root: SCNNode) {
        if root.childNode(withName: "htJpyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softJoePyeStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJpyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJpyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softJoePyeLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJpyBees(on root: SCNNode) {
        if root.childNode(withName: "htJpyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softJoePyeBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJpyDew(on root: SCNNode) {
        if root.childNode(withName: "htJpyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softJoePyeDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJpyGrass(on root: SCNNode) {
        if root.childNode(withName: "htJpyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softJoePyeGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJpyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJpyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpyButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softJoePyeButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJpyStone(on root: SCNNode) {
        if root.childNode(withName: "htJpyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softJoePyeStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJpySoil(on root: SCNNode) {
        if root.childNode(withName: "htJpySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJoePyeSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJpyCloth(on root: SCNNode) {
        if root.childNode(withName: "htJpyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJoePyeCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJpyBase(on root: SCNNode) {
        if root.childNode(withName: "htJpyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJoePyeBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJpyShadow(on root: SCNNode) {
        if root.childNode(withName: "htJpyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJoePyeShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJoePyeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
