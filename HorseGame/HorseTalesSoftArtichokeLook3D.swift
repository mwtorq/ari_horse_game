import SceneKit
import UIKit

/// Soft HT SoftArtichoke accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArtichokeLook3D {

    static func applyAll(on root: SCNNode) {{
        addArtBlooms(on: root)
        addArtStems(on: root)
        addArtLeaves(on: root)
        addArtBees(on: root)
        addArtDew(on: root)
        addArtGrass(on: root)
        addArtButterfly(on: root)
        addArtStone(on: root)
        addArtSoil(on: root)
        addArtCloth(on: root)
        addArtBase(on: root)
        addArtShadow(on: root)
        polishSoftArtichokeMaterials(on: root)
    }

    private static func addArtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htArtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArtBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softArtichokeBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addArtStems(on root: SCNNode) {
        if root.childNode(withName: "htArtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArtStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softArtichokeStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addArtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htArtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArtLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softArtichokeLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addArtBees(on root: SCNNode) {
        if root.childNode(withName: "htArtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArtBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softArtichokeBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addArtDew(on root: SCNNode) {
        if root.childNode(withName: "htArtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArtDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softArtichokeDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addArtGrass(on root: SCNNode) {
        if root.childNode(withName: "htArtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArtGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softArtichokeGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addArtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htArtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArtButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softArtichokeButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addArtStone(on root: SCNNode) {
        if root.childNode(withName: "htArtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArtStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softArtichokeStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addArtSoil(on root: SCNNode) {
        if root.childNode(withName: "htArtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArtSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArtichokeSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addArtCloth(on root: SCNNode) {
        if root.childNode(withName: "htArtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArtCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArtichokeCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addArtBase(on root: SCNNode) {
        if root.childNode(withName: "htArtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArtBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArtichokeBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addArtShadow(on root: SCNNode) {
        if root.childNode(withName: "htArtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArtShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArtichokeShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArtichokeMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
