import SceneKit
import UIKit

/// Soft HT SoftTeasel accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeaselLook3D {

    static func applyAll(on root: SCNNode) {
        addTslBlooms(on: root)
        addTslStems(on: root)
        addTslLeaves(on: root)
        addTslBees(on: root)
        addTslDew(on: root)
        addTslGrass(on: root)
        addTslButterfly(on: root)
        addTslStone(on: root)
        addTslSoil(on: root)
        addTslCloth(on: root)
        addTslBase(on: root)
        addTslShadow(on: root)
        polishSoftTeaselMaterials(on: root)
    }

    private static func addTslBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTslBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTslBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeaselBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTslStems(on root: SCNNode) {
        if root.childNode(withName: "htTslStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTslStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeaselStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTslLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTslLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTslLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeaselLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTslBees(on root: SCNNode) {
        if root.childNode(withName: "htTslBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTslBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeaselBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTslDew(on root: SCNNode) {
        if root.childNode(withName: "htTslDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTslDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeaselDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTslGrass(on root: SCNNode) {
        if root.childNode(withName: "htTslGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTslGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeaselGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTslButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTslButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTslButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeaselButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTslStone(on root: SCNNode) {
        if root.childNode(withName: "htTslStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTslStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeaselStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTslSoil(on root: SCNNode) {
        if root.childNode(withName: "htTslSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTslSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeaselSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTslCloth(on root: SCNNode) {
        if root.childNode(withName: "htTslCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTslCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeaselCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTslBase(on root: SCNNode) {
        if root.childNode(withName: "htTslBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTslBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeaselBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTslShadow(on root: SCNNode) {
        if root.childNode(withName: "htTslShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTslShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeaselShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeaselMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
