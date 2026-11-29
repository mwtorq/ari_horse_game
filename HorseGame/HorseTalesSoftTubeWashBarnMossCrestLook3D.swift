import SceneKit
import UIKit

/// Soft HT SoftTubeWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRWBlooms(on: root)
        addJRWStems(on: root)
        addJRWLeaves(on: root)
        addJRWBees(on: root)
        addJRWDew(on: root)
        addJRWGrass(on: root)
        addJRWButterfly(on: root)
        addJRWStone(on: root)
        addJRWSoil(on: root)
        addJRWCloth(on: root)
        addJRWBase(on: root)
        addJRWShadow(on: root)
        polishSoftTubeWashBarnMossCrestMaterials(on: root)
    }

    private static func addJRWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRWStems(on root: SCNNode) {
        if root.childNode(withName: "htJRWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRWBees(on root: SCNNode) {
        if root.childNode(withName: "htJRWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRWDew(on root: SCNNode) {
        if root.childNode(withName: "htJRWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRWStone(on root: SCNNode) {
        if root.childNode(withName: "htJRWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJRWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTubeWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJRWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTubeWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRWBase(on root: SCNNode) {
        if root.childNode(withName: "htJRWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTubeWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTubeWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
