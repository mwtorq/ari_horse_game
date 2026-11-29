import SceneKit
import UIKit

/// Soft HT SoftCollardRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCollardRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAICBlooms(on: root)
        addAICStems(on: root)
        addAICLeaves(on: root)
        addAICBees(on: root)
        addAICDew(on: root)
        addAICGrass(on: root)
        addAICButterfly(on: root)
        addAICStone(on: root)
        addAICSoil(on: root)
        addAICCloth(on: root)
        addAICBase(on: root)
        addAICShadow(on: root)
        polishSoftCollardRowMossCrestMaterials(on: root)
    }

    private static func addAICBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAICBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAICBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCollardRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAICStems(on root: SCNNode) {
        if root.childNode(withName: "htAICStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAICStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCollardRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAICLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAICLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAICLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCollardRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAICBees(on root: SCNNode) {
        if root.childNode(withName: "htAICBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAICBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCollardRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAICDew(on root: SCNNode) {
        if root.childNode(withName: "htAICDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAICDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCollardRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAICGrass(on root: SCNNode) {
        if root.childNode(withName: "htAICGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAICGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCollardRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAICButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAICButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAICButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCollardRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAICStone(on root: SCNNode) {
        if root.childNode(withName: "htAICStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAICStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCollardRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAICSoil(on root: SCNNode) {
        if root.childNode(withName: "htAICSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAICSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCollardRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAICCloth(on root: SCNNode) {
        if root.childNode(withName: "htAICCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAICCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCollardRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAICBase(on root: SCNNode) {
        if root.childNode(withName: "htAICBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAICBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCollardRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAICShadow(on root: SCNNode) {
        if root.childNode(withName: "htAICShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAICShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCollardRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCollardRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
