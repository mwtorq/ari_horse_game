import SceneKit
import UIKit

/// Soft HT SoftRedRiceRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRedRiceRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFABlooms(on: root)
        addAFAStems(on: root)
        addAFALeaves(on: root)
        addAFABees(on: root)
        addAFADew(on: root)
        addAFAGrass(on: root)
        addAFAButterfly(on: root)
        addAFAStone(on: root)
        addAFASoil(on: root)
        addAFACloth(on: root)
        addAFABase(on: root)
        addAFAShadow(on: root)
        polishSoftRedRiceRowMossCrestMaterials(on: root)
    }

    private static func addAFABlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRedRiceRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFAStems(on root: SCNNode) {
        if root.childNode(withName: "htAFAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRedRiceRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFALeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRedRiceRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFABees(on root: SCNNode) {
        if root.childNode(withName: "htAFABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRedRiceRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFADew(on root: SCNNode) {
        if root.childNode(withName: "htAFADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRedRiceRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFAGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRedRiceRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRedRiceRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFAStone(on root: SCNNode) {
        if root.childNode(withName: "htAFAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRedRiceRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFASoil(on root: SCNNode) {
        if root.childNode(withName: "htAFASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRedRiceRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFACloth(on root: SCNNode) {
        if root.childNode(withName: "htAFACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRedRiceRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFABase(on root: SCNNode) {
        if root.childNode(withName: "htAFABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRedRiceRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFAShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRedRiceRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRedRiceRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
