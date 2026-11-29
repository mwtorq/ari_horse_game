import SceneKit
import UIKit

/// Soft HT SoftFigGroveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFigGroveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMKBlooms(on: root)
        addAMKStems(on: root)
        addAMKLeaves(on: root)
        addAMKBees(on: root)
        addAMKDew(on: root)
        addAMKGrass(on: root)
        addAMKButterfly(on: root)
        addAMKStone(on: root)
        addAMKSoil(on: root)
        addAMKCloth(on: root)
        addAMKBase(on: root)
        addAMKShadow(on: root)
        polishSoftFigGroveMossCrestMaterials(on: root)
    }

    private static func addAMKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFigGroveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMKStems(on root: SCNNode) {
        if root.childNode(withName: "htAMKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFigGroveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFigGroveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMKBees(on root: SCNNode) {
        if root.childNode(withName: "htAMKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFigGroveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMKDew(on root: SCNNode) {
        if root.childNode(withName: "htAMKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFigGroveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMKGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFigGroveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFigGroveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMKStone(on root: SCNNode) {
        if root.childNode(withName: "htAMKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFigGroveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMKSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFigGroveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMKCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFigGroveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMKBase(on root: SCNNode) {
        if root.childNode(withName: "htAMKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFigGroveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMKShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFigGroveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFigGroveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
