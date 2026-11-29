import SceneKit
import UIKit

/// Soft HT SoftPowerStripMountMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPowerStripMountMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEAOBlooms(on: root)
        addEAOStems(on: root)
        addEAOLeaves(on: root)
        addEAOBees(on: root)
        addEAODew(on: root)
        addEAOGrass(on: root)
        addEAOButterfly(on: root)
        addEAOStone(on: root)
        addEAOSoil(on: root)
        addEAOCloth(on: root)
        addEAOBase(on: root)
        addEAOShadow(on: root)
        polishSoftPowerStripMountMossCrestMaterials(on: root)
    }

    private static func addEAOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEAOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPowerStripMountMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAOStems(on root: SCNNode) {
        if root.childNode(withName: "htEAOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPowerStripMountMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEAOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPowerStripMountMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEAOBees(on root: SCNNode) {
        if root.childNode(withName: "htEAOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPowerStripMountMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAODew(on root: SCNNode) {
        if root.childNode(withName: "htEAODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPowerStripMountMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEAOGrass(on root: SCNNode) {
        if root.childNode(withName: "htEAOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPowerStripMountMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEAOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEAOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPowerStripMountMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAOStone(on root: SCNNode) {
        if root.childNode(withName: "htEAOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPowerStripMountMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAOSoil(on root: SCNNode) {
        if root.childNode(withName: "htEAOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPowerStripMountMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAOCloth(on root: SCNNode) {
        if root.childNode(withName: "htEAOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPowerStripMountMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAOBase(on root: SCNNode) {
        if root.childNode(withName: "htEAOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPowerStripMountMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAOShadow(on root: SCNNode) {
        if root.childNode(withName: "htEAOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPowerStripMountMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPowerStripMountMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
