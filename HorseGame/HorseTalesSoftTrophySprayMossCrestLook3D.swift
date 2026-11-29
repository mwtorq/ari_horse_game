import SceneKit
import UIKit

/// Soft HT SoftTrophySprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophySprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPEBlooms(on: root)
        addIPEStems(on: root)
        addIPELeaves(on: root)
        addIPEBees(on: root)
        addIPEDew(on: root)
        addIPEGrass(on: root)
        addIPEButterfly(on: root)
        addIPEStone(on: root)
        addIPESoil(on: root)
        addIPECloth(on: root)
        addIPEBase(on: root)
        addIPEShadow(on: root)
        polishSoftTrophySprayMossCrestMaterials(on: root)
    }

    private static func addIPEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophySprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPEStems(on root: SCNNode) {
        if root.childNode(withName: "htIPEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophySprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPELeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophySprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPEBees(on root: SCNNode) {
        if root.childNode(withName: "htIPEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophySprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPEDew(on root: SCNNode) {
        if root.childNode(withName: "htIPEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophySprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPEGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophySprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophySprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPEStone(on root: SCNNode) {
        if root.childNode(withName: "htIPEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophySprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPESoil(on root: SCNNode) {
        if root.childNode(withName: "htIPESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrophySprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPECloth(on root: SCNNode) {
        if root.childNode(withName: "htIPECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrophySprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPEBase(on root: SCNNode) {
        if root.childNode(withName: "htIPEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrophySprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPEShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrophySprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophySprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
