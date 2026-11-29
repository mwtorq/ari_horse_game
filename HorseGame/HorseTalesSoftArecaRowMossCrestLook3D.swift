import SceneKit
import UIKit

/// Soft HT SoftArecaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArecaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANABlooms(on: root)
        addANAStems(on: root)
        addANALeaves(on: root)
        addANABees(on: root)
        addANADew(on: root)
        addANAGrass(on: root)
        addANAButterfly(on: root)
        addANAStone(on: root)
        addANASoil(on: root)
        addANACloth(on: root)
        addANABase(on: root)
        addANAShadow(on: root)
        polishSoftArecaRowMossCrestMaterials(on: root)
    }

    private static func addANABlooms(on root: SCNNode) {
        if root.childNode(withName: "htANABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softArecaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANAStems(on root: SCNNode) {
        if root.childNode(withName: "htANAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softArecaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANALeaves(on root: SCNNode) {
        if root.childNode(withName: "htANALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softArecaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANABees(on root: SCNNode) {
        if root.childNode(withName: "htANABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softArecaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANADew(on root: SCNNode) {
        if root.childNode(withName: "htANADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softArecaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANAGrass(on root: SCNNode) {
        if root.childNode(withName: "htANAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softArecaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softArecaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANAStone(on root: SCNNode) {
        if root.childNode(withName: "htANAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softArecaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANASoil(on root: SCNNode) {
        if root.childNode(withName: "htANASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArecaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANACloth(on root: SCNNode) {
        if root.childNode(withName: "htANACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArecaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANABase(on root: SCNNode) {
        if root.childNode(withName: "htANABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArecaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANAShadow(on root: SCNNode) {
        if root.childNode(withName: "htANAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArecaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArecaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
