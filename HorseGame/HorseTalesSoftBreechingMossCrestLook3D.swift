import SceneKit
import UIKit

/// Soft HT SoftBreechingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMdwBlooms(on: root)
        addMdwStems(on: root)
        addMdwLeaves(on: root)
        addMdwBees(on: root)
        addMdwDew(on: root)
        addMdwGrass(on: root)
        addMdwButterfly(on: root)
        addMdwStone(on: root)
        addMdwSoil(on: root)
        addMdwCloth(on: root)
        addMdwBase(on: root)
        addMdwShadow(on: root)
        polishSoftBreechingMossCrestMaterials(on: root)
    }

    private static func addMdwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMdwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMdwStems(on root: SCNNode) {
        if root.childNode(withName: "htMdwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMdwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMdwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMdwBees(on root: SCNNode) {
        if root.childNode(withName: "htMdwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMdwDew(on root: SCNNode) {
        if root.childNode(withName: "htMdwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMdwGrass(on root: SCNNode) {
        if root.childNode(withName: "htMdwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMdwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMdwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMdwStone(on root: SCNNode) {
        if root.childNode(withName: "htMdwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMdwSoil(on root: SCNNode) {
        if root.childNode(withName: "htMdwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMdwCloth(on root: SCNNode) {
        if root.childNode(withName: "htMdwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMdwBase(on root: SCNNode) {
        if root.childNode(withName: "htMdwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMdwShadow(on root: SCNNode) {
        if root.childNode(withName: "htMdwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
