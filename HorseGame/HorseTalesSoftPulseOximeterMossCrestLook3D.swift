import SceneKit
import UIKit

/// Soft HT SoftPulseOximeterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPulseOximeterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKBBlooms(on: root)
        addCKBStems(on: root)
        addCKBLeaves(on: root)
        addCKBBees(on: root)
        addCKBDew(on: root)
        addCKBGrass(on: root)
        addCKBButterfly(on: root)
        addCKBStone(on: root)
        addCKBSoil(on: root)
        addCKBCloth(on: root)
        addCKBBase(on: root)
        addCKBShadow(on: root)
        polishSoftPulseOximeterMossCrestMaterials(on: root)
    }

    private static func addCKBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKBBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPulseOximeterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKBStems(on root: SCNNode) {
        if root.childNode(withName: "htCKBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKBStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPulseOximeterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKBLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPulseOximeterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKBBees(on root: SCNNode) {
        if root.childNode(withName: "htCKBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKBBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPulseOximeterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKBDew(on root: SCNNode) {
        if root.childNode(withName: "htCKBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKBDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPulseOximeterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKBGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPulseOximeterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKBButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPulseOximeterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKBStone(on root: SCNNode) {
        if root.childNode(withName: "htCKBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKBStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPulseOximeterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKBSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPulseOximeterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKBCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPulseOximeterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKBBase(on root: SCNNode) {
        if root.childNode(withName: "htCKBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKBBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPulseOximeterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKBShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPulseOximeterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPulseOximeterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
