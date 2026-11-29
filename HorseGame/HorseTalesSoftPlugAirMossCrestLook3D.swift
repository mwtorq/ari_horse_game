import SceneKit
import UIKit

/// Soft HT SoftPlugAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlugAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMYBlooms(on: root)
        addEMYStems(on: root)
        addEMYLeaves(on: root)
        addEMYBees(on: root)
        addEMYDew(on: root)
        addEMYGrass(on: root)
        addEMYButterfly(on: root)
        addEMYStone(on: root)
        addEMYSoil(on: root)
        addEMYCloth(on: root)
        addEMYBase(on: root)
        addEMYShadow(on: root)
        polishSoftPlugAirMossCrestMaterials(on: root)
    }

    private static func addEMYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlugAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMYStems(on root: SCNNode) {
        if root.childNode(withName: "htEMYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlugAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlugAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMYBees(on root: SCNNode) {
        if root.childNode(withName: "htEMYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlugAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMYDew(on root: SCNNode) {
        if root.childNode(withName: "htEMYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlugAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMYGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlugAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlugAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMYStone(on root: SCNNode) {
        if root.childNode(withName: "htEMYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlugAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMYSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlugAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMYCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlugAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMYBase(on root: SCNNode) {
        if root.childNode(withName: "htEMYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlugAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMYShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlugAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlugAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
