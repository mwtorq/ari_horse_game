import SceneKit
import UIKit

/// Soft HT SoftTrailerTieMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerTieMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZTBlooms(on: root)
        addAZTStems(on: root)
        addAZTLeaves(on: root)
        addAZTBees(on: root)
        addAZTDew(on: root)
        addAZTGrass(on: root)
        addAZTButterfly(on: root)
        addAZTStone(on: root)
        addAZTSoil(on: root)
        addAZTCloth(on: root)
        addAZTBase(on: root)
        addAZTShadow(on: root)
        polishSoftTrailerTieMossCrestMaterials(on: root)
    }

    private static func addAZTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZTBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerTieMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZTStems(on root: SCNNode) {
        if root.childNode(withName: "htAZTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZTStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerTieMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZTLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerTieMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZTBees(on root: SCNNode) {
        if root.childNode(withName: "htAZTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZTBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerTieMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZTDew(on root: SCNNode) {
        if root.childNode(withName: "htAZTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZTDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerTieMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZTGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZTGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerTieMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZTButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerTieMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZTStone(on root: SCNNode) {
        if root.childNode(withName: "htAZTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZTStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerTieMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZTSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZTSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailerTieMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZTCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZTCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailerTieMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZTBase(on root: SCNNode) {
        if root.childNode(withName: "htAZTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZTBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailerTieMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZTShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZTShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailerTieMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerTieMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
