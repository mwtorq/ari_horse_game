import SceneKit
import UIKit

/// Soft HT SoftPheasantMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPheasantMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDiqBlooms(on: root)
        addDiqStems(on: root)
        addDiqLeaves(on: root)
        addDiqBees(on: root)
        addDiqDew(on: root)
        addDiqGrass(on: root)
        addDiqButterfly(on: root)
        addDiqStone(on: root)
        addDiqSoil(on: root)
        addDiqCloth(on: root)
        addDiqBase(on: root)
        addDiqShadow(on: root)
        polishSoftPheasantMossCrestMaterials(on: root)
    }

    private static func addDiqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDiqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPheasantMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDiqStems(on root: SCNNode) {
        if root.childNode(withName: "htDiqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPheasantMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDiqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDiqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPheasantMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDiqBees(on root: SCNNode) {
        if root.childNode(withName: "htDiqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPheasantMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDiqDew(on root: SCNNode) {
        if root.childNode(withName: "htDiqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPheasantMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDiqGrass(on root: SCNNode) {
        if root.childNode(withName: "htDiqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPheasantMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDiqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDiqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPheasantMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDiqStone(on root: SCNNode) {
        if root.childNode(withName: "htDiqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPheasantMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDiqSoil(on root: SCNNode) {
        if root.childNode(withName: "htDiqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPheasantMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDiqCloth(on root: SCNNode) {
        if root.childNode(withName: "htDiqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPheasantMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDiqBase(on root: SCNNode) {
        if root.childNode(withName: "htDiqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPheasantMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDiqShadow(on root: SCNNode) {
        if root.childNode(withName: "htDiqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPheasantMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPheasantMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
