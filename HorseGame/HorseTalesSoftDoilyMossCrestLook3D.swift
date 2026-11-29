import SceneKit
import UIKit

/// Soft HT SoftDoilyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDoilyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRnaBlooms(on: root)
        addRnaStems(on: root)
        addRnaLeaves(on: root)
        addRnaBees(on: root)
        addRnaDew(on: root)
        addRnaGrass(on: root)
        addRnaButterfly(on: root)
        addRnaStone(on: root)
        addRnaSoil(on: root)
        addRnaCloth(on: root)
        addRnaBase(on: root)
        addRnaShadow(on: root)
        polishSoftDoilyMossCrestMaterials(on: root)
    }

    private static func addRnaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRnaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnaBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDoilyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRnaStems(on root: SCNNode) {
        if root.childNode(withName: "htRnaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnaStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDoilyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRnaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRnaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnaLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDoilyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRnaBees(on root: SCNNode) {
        if root.childNode(withName: "htRnaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnaBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDoilyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRnaDew(on root: SCNNode) {
        if root.childNode(withName: "htRnaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnaDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDoilyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRnaGrass(on root: SCNNode) {
        if root.childNode(withName: "htRnaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnaGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDoilyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRnaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRnaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnaButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDoilyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRnaStone(on root: SCNNode) {
        if root.childNode(withName: "htRnaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnaStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDoilyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRnaSoil(on root: SCNNode) {
        if root.childNode(withName: "htRnaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnaSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDoilyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRnaCloth(on root: SCNNode) {
        if root.childNode(withName: "htRnaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnaCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDoilyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRnaBase(on root: SCNNode) {
        if root.childNode(withName: "htRnaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnaBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDoilyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRnaShadow(on root: SCNNode) {
        if root.childNode(withName: "htRnaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnaShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDoilyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDoilyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
