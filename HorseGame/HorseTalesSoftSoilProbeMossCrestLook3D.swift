import SceneKit
import UIKit

/// Soft HT SoftSoilProbeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoilProbeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQIBlooms(on: root)
        addDQIStems(on: root)
        addDQILeaves(on: root)
        addDQIBees(on: root)
        addDQIDew(on: root)
        addDQIGrass(on: root)
        addDQIButterfly(on: root)
        addDQIStone(on: root)
        addDQISoil(on: root)
        addDQICloth(on: root)
        addDQIBase(on: root)
        addDQIShadow(on: root)
        polishSoftSoilProbeMossCrestMaterials(on: root)
    }

    private static func addDQIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoilProbeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQIStems(on root: SCNNode) {
        if root.childNode(withName: "htDQIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoilProbeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoilProbeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQIBees(on root: SCNNode) {
        if root.childNode(withName: "htDQIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoilProbeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQIDew(on root: SCNNode) {
        if root.childNode(withName: "htDQIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoilProbeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoilProbeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoilProbeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQIStone(on root: SCNNode) {
        if root.childNode(withName: "htDQIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoilProbeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQISoil(on root: SCNNode) {
        if root.childNode(withName: "htDQISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSoilProbeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQICloth(on root: SCNNode) {
        if root.childNode(withName: "htDQICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSoilProbeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQIBase(on root: SCNNode) {
        if root.childNode(withName: "htDQIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSoilProbeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSoilProbeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoilProbeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
