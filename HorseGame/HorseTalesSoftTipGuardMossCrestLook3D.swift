import SceneKit
import UIKit

/// Soft HT SoftTipGuardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTipGuardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDIBBlooms(on: root)
        addDIBStems(on: root)
        addDIBLeaves(on: root)
        addDIBBees(on: root)
        addDIBDew(on: root)
        addDIBGrass(on: root)
        addDIBButterfly(on: root)
        addDIBStone(on: root)
        addDIBSoil(on: root)
        addDIBCloth(on: root)
        addDIBBase(on: root)
        addDIBShadow(on: root)
        polishSoftTipGuardMossCrestMaterials(on: root)
    }

    private static func addDIBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDIBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIBBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTipGuardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIBStems(on root: SCNNode) {
        if root.childNode(withName: "htDIBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIBStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTipGuardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDIBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIBLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTipGuardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDIBBees(on root: SCNNode) {
        if root.childNode(withName: "htDIBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIBBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTipGuardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIBDew(on root: SCNNode) {
        if root.childNode(withName: "htDIBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIBDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTipGuardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDIBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDIBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIBGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTipGuardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDIBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDIBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIBButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTipGuardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIBStone(on root: SCNNode) {
        if root.childNode(withName: "htDIBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIBStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTipGuardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDIBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIBSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTipGuardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDIBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIBCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTipGuardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIBBase(on root: SCNNode) {
        if root.childNode(withName: "htDIBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIBBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTipGuardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDIBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIBShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTipGuardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTipGuardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
