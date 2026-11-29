import SceneKit
import UIKit

/// Soft HT SoftVerticalPoleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVerticalPoleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYTBlooms(on: root)
        addAYTStems(on: root)
        addAYTLeaves(on: root)
        addAYTBees(on: root)
        addAYTDew(on: root)
        addAYTGrass(on: root)
        addAYTButterfly(on: root)
        addAYTStone(on: root)
        addAYTSoil(on: root)
        addAYTCloth(on: root)
        addAYTBase(on: root)
        addAYTShadow(on: root)
        polishSoftVerticalPoleMossCrestMaterials(on: root)
    }

    private static func addAYTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softVerticalPoleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYTStems(on root: SCNNode) {
        if root.childNode(withName: "htAYTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softVerticalPoleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softVerticalPoleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYTBees(on root: SCNNode) {
        if root.childNode(withName: "htAYTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softVerticalPoleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYTDew(on root: SCNNode) {
        if root.childNode(withName: "htAYTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softVerticalPoleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYTGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softVerticalPoleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softVerticalPoleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYTStone(on root: SCNNode) {
        if root.childNode(withName: "htAYTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softVerticalPoleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYTSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVerticalPoleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYTCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVerticalPoleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYTBase(on root: SCNNode) {
        if root.childNode(withName: "htAYTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVerticalPoleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYTShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVerticalPoleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVerticalPoleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
