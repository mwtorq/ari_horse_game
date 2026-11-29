import SceneKit
import UIKit

/// Soft HT SoftSuetCageMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSuetCageMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSKBlooms(on: root)
        addDSKStems(on: root)
        addDSKLeaves(on: root)
        addDSKBees(on: root)
        addDSKDew(on: root)
        addDSKGrass(on: root)
        addDSKButterfly(on: root)
        addDSKStone(on: root)
        addDSKSoil(on: root)
        addDSKCloth(on: root)
        addDSKBase(on: root)
        addDSKShadow(on: root)
        polishSoftSuetCageMossCrestMaterials(on: root)
    }

    private static func addDSKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSuetCageMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSKStems(on root: SCNNode) {
        if root.childNode(withName: "htDSKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSuetCageMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSuetCageMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSKBees(on root: SCNNode) {
        if root.childNode(withName: "htDSKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSuetCageMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSKDew(on root: SCNNode) {
        if root.childNode(withName: "htDSKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSuetCageMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSuetCageMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSuetCageMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSKStone(on root: SCNNode) {
        if root.childNode(withName: "htDSKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSuetCageMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSuetCageMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSuetCageMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSKBase(on root: SCNNode) {
        if root.childNode(withName: "htDSKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSuetCageMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSuetCageMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSuetCageMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
