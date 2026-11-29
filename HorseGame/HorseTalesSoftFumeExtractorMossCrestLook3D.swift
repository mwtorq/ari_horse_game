import SceneKit
import UIKit

/// Soft HT SoftFumeExtractorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFumeExtractorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHWBlooms(on: root)
        addEHWStems(on: root)
        addEHWLeaves(on: root)
        addEHWBees(on: root)
        addEHWDew(on: root)
        addEHWGrass(on: root)
        addEHWButterfly(on: root)
        addEHWStone(on: root)
        addEHWSoil(on: root)
        addEHWCloth(on: root)
        addEHWBase(on: root)
        addEHWShadow(on: root)
        polishSoftFumeExtractorMossCrestMaterials(on: root)
    }

    private static func addEHWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFumeExtractorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHWStems(on root: SCNNode) {
        if root.childNode(withName: "htEHWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFumeExtractorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFumeExtractorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHWBees(on root: SCNNode) {
        if root.childNode(withName: "htEHWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFumeExtractorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHWDew(on root: SCNNode) {
        if root.childNode(withName: "htEHWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFumeExtractorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHWGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFumeExtractorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFumeExtractorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHWStone(on root: SCNNode) {
        if root.childNode(withName: "htEHWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFumeExtractorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHWSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFumeExtractorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHWCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFumeExtractorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHWBase(on root: SCNNode) {
        if root.childNode(withName: "htEHWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFumeExtractorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHWShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFumeExtractorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFumeExtractorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
