import SceneKit
import UIKit

/// Soft HT SoftNitrileGloveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNitrileGloveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLPBlooms(on: root)
        addCLPStems(on: root)
        addCLPLeaves(on: root)
        addCLPBees(on: root)
        addCLPDew(on: root)
        addCLPGrass(on: root)
        addCLPButterfly(on: root)
        addCLPStone(on: root)
        addCLPSoil(on: root)
        addCLPCloth(on: root)
        addCLPBase(on: root)
        addCLPShadow(on: root)
        polishSoftNitrileGloveMossCrestMaterials(on: root)
    }

    private static func addCLPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLPBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNitrileGloveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLPStems(on root: SCNNode) {
        if root.childNode(withName: "htCLPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLPStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNitrileGloveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLPLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNitrileGloveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLPBees(on root: SCNNode) {
        if root.childNode(withName: "htCLPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLPBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNitrileGloveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLPDew(on root: SCNNode) {
        if root.childNode(withName: "htCLPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLPDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNitrileGloveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLPGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNitrileGloveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLPButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNitrileGloveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLPStone(on root: SCNNode) {
        if root.childNode(withName: "htCLPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLPStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNitrileGloveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLPSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNitrileGloveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLPCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNitrileGloveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLPBase(on root: SCNNode) {
        if root.childNode(withName: "htCLPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLPBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNitrileGloveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLPShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNitrileGloveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNitrileGloveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
