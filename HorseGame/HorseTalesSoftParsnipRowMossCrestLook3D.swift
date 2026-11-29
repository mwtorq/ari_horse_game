import SceneKit
import UIKit

/// Soft HT SoftParsnipRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftParsnipRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJABlooms(on: root)
        addAJAStems(on: root)
        addAJALeaves(on: root)
        addAJABees(on: root)
        addAJADew(on: root)
        addAJAGrass(on: root)
        addAJAButterfly(on: root)
        addAJAStone(on: root)
        addAJASoil(on: root)
        addAJACloth(on: root)
        addAJABase(on: root)
        addAJAShadow(on: root)
        polishSoftParsnipRowMossCrestMaterials(on: root)
    }

    private static func addAJABlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softParsnipRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJAStems(on root: SCNNode) {
        if root.childNode(withName: "htAJAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softParsnipRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJALeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softParsnipRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJABees(on root: SCNNode) {
        if root.childNode(withName: "htAJABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softParsnipRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJADew(on root: SCNNode) {
        if root.childNode(withName: "htAJADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softParsnipRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJAGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softParsnipRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softParsnipRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJAStone(on root: SCNNode) {
        if root.childNode(withName: "htAJAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softParsnipRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJASoil(on root: SCNNode) {
        if root.childNode(withName: "htAJASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softParsnipRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJACloth(on root: SCNNode) {
        if root.childNode(withName: "htAJACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softParsnipRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJABase(on root: SCNNode) {
        if root.childNode(withName: "htAJABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softParsnipRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJAShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softParsnipRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftParsnipRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
