import SceneKit
import UIKit

/// Soft HT SoftJacketBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJABlooms(on: root)
        addIJAStems(on: root)
        addIJALeaves(on: root)
        addIJABees(on: root)
        addIJADew(on: root)
        addIJAGrass(on: root)
        addIJAButterfly(on: root)
        addIJAStone(on: root)
        addIJASoil(on: root)
        addIJACloth(on: root)
        addIJABase(on: root)
        addIJAShadow(on: root)
        polishSoftJacketBagBarnMossCrestMaterials(on: root)
    }

    private static func addIJABlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJAStems(on root: SCNNode) {
        if root.childNode(withName: "htIJAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJALeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJABees(on root: SCNNode) {
        if root.childNode(withName: "htIJABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJADew(on root: SCNNode) {
        if root.childNode(withName: "htIJADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJAGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJAStone(on root: SCNNode) {
        if root.childNode(withName: "htIJAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJASoil(on root: SCNNode) {
        if root.childNode(withName: "htIJASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJacketBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJACloth(on root: SCNNode) {
        if root.childNode(withName: "htIJACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJacketBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJABase(on root: SCNNode) {
        if root.childNode(withName: "htIJABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJacketBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJAShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJacketBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
