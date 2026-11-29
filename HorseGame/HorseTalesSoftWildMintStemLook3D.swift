import SceneKit
import UIKit

/// Soft HT SoftWildMintStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWildMintStemLook3D {

    static func applyAll(on root: SCNNode) {
        addWmsBlooms(on: root)
        addWmsStems(on: root)
        addWmsLeaves(on: root)
        addWmsBees(on: root)
        addWmsDew(on: root)
        addWmsGrass(on: root)
        addWmsButterfly(on: root)
        addWmsStone(on: root)
        addWmsSoil(on: root)
        addWmsCloth(on: root)
        addWmsBase(on: root)
        addWmsShadow(on: root)
        polishSoftWildMintStemMaterials(on: root)
    }

    private static func addWmsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWmsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWildMintStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmsStems(on root: SCNNode) {
        if root.childNode(withName: "htWmsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWildMintStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWmsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWmsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWildMintStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.42)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWmsBees(on root: SCNNode) {
        if root.childNode(withName: "htWmsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWildMintStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.57)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmsDew(on root: SCNNode) {
        if root.childNode(withName: "htWmsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWildMintStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.52)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWmsGrass(on root: SCNNode) {
        if root.childNode(withName: "htWmsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWildMintStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.37)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWmsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWmsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWildMintStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmsStone(on root: SCNNode) {
        if root.childNode(withName: "htWmsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWildMintStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.62)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWmsSoil(on root: SCNNode) {
        if root.childNode(withName: "htWmsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildMintStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmsCloth(on root: SCNNode) {
        if root.childNode(withName: "htWmsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildMintStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmsBase(on root: SCNNode) {
        if root.childNode(withName: "htWmsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildMintStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmsShadow(on root: SCNNode) {
        if root.childNode(withName: "htWmsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildMintStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWildMintStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
