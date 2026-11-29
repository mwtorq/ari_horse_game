import SceneKit
import UIKit

/// Soft HT SoftHazelnutRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHazelnutRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALEBlooms(on: root)
        addALEStems(on: root)
        addALELeaves(on: root)
        addALEBees(on: root)
        addALEDew(on: root)
        addALEGrass(on: root)
        addALEButterfly(on: root)
        addALEStone(on: root)
        addALESoil(on: root)
        addALECloth(on: root)
        addALEBase(on: root)
        addALEShadow(on: root)
        polishSoftHazelnutRowMossCrestMaterials(on: root)
    }

    private static func addALEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htALEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHazelnutRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALEStems(on root: SCNNode) {
        if root.childNode(withName: "htALEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHazelnutRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALELeaves(on root: SCNNode) {
        if root.childNode(withName: "htALELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHazelnutRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALEBees(on root: SCNNode) {
        if root.childNode(withName: "htALEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHazelnutRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALEDew(on root: SCNNode) {
        if root.childNode(withName: "htALEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHazelnutRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALEGrass(on root: SCNNode) {
        if root.childNode(withName: "htALEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHazelnutRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHazelnutRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALEStone(on root: SCNNode) {
        if root.childNode(withName: "htALEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHazelnutRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALESoil(on root: SCNNode) {
        if root.childNode(withName: "htALESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHazelnutRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALECloth(on root: SCNNode) {
        if root.childNode(withName: "htALECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHazelnutRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALEBase(on root: SCNNode) {
        if root.childNode(withName: "htALEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHazelnutRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALEShadow(on root: SCNNode) {
        if root.childNode(withName: "htALEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHazelnutRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHazelnutRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
