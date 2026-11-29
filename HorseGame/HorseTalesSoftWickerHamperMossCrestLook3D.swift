import SceneKit
import UIKit

/// Soft HT SoftWickerHamperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWickerHamperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTbuBlooms(on: root)
        addTbuStems(on: root)
        addTbuLeaves(on: root)
        addTbuBees(on: root)
        addTbuDew(on: root)
        addTbuGrass(on: root)
        addTbuButterfly(on: root)
        addTbuStone(on: root)
        addTbuSoil(on: root)
        addTbuCloth(on: root)
        addTbuBase(on: root)
        addTbuShadow(on: root)
        polishSoftWickerHamperMossCrestMaterials(on: root)
    }

    private static func addTbuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTbuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbuBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWickerHamperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTbuStems(on root: SCNNode) {
        if root.childNode(withName: "htTbuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbuStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWickerHamperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTbuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTbuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbuLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWickerHamperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTbuBees(on root: SCNNode) {
        if root.childNode(withName: "htTbuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbuBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWickerHamperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTbuDew(on root: SCNNode) {
        if root.childNode(withName: "htTbuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbuDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWickerHamperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTbuGrass(on root: SCNNode) {
        if root.childNode(withName: "htTbuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbuGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWickerHamperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTbuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTbuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbuButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWickerHamperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTbuStone(on root: SCNNode) {
        if root.childNode(withName: "htTbuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbuStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWickerHamperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTbuSoil(on root: SCNNode) {
        if root.childNode(withName: "htTbuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbuSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWickerHamperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTbuCloth(on root: SCNNode) {
        if root.childNode(withName: "htTbuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbuCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWickerHamperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTbuBase(on root: SCNNode) {
        if root.childNode(withName: "htTbuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbuBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWickerHamperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTbuShadow(on root: SCNNode) {
        if root.childNode(withName: "htTbuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbuShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWickerHamperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWickerHamperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
