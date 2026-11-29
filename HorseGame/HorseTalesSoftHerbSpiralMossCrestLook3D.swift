import SceneKit
import UIKit

/// Soft HT SoftHerbSpiralMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHerbSpiralMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPMBlooms(on: root)
        addAPMStems(on: root)
        addAPMLeaves(on: root)
        addAPMBees(on: root)
        addAPMDew(on: root)
        addAPMGrass(on: root)
        addAPMButterfly(on: root)
        addAPMStone(on: root)
        addAPMSoil(on: root)
        addAPMCloth(on: root)
        addAPMBase(on: root)
        addAPMShadow(on: root)
        polishSoftHerbSpiralMossCrestMaterials(on: root)
    }

    private static func addAPMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHerbSpiralMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPMStems(on root: SCNNode) {
        if root.childNode(withName: "htAPMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHerbSpiralMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHerbSpiralMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPMBees(on root: SCNNode) {
        if root.childNode(withName: "htAPMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHerbSpiralMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPMDew(on root: SCNNode) {
        if root.childNode(withName: "htAPMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHerbSpiralMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPMGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHerbSpiralMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHerbSpiralMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPMStone(on root: SCNNode) {
        if root.childNode(withName: "htAPMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHerbSpiralMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPMSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHerbSpiralMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPMCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHerbSpiralMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPMBase(on root: SCNNode) {
        if root.childNode(withName: "htAPMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHerbSpiralMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPMShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHerbSpiralMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHerbSpiralMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
