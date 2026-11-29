import SceneKit
import UIKit

/// Soft HT SoftFriseeRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFriseeRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAIKBlooms(on: root)
        addAIKStems(on: root)
        addAIKLeaves(on: root)
        addAIKBees(on: root)
        addAIKDew(on: root)
        addAIKGrass(on: root)
        addAIKButterfly(on: root)
        addAIKStone(on: root)
        addAIKSoil(on: root)
        addAIKCloth(on: root)
        addAIKBase(on: root)
        addAIKShadow(on: root)
        polishSoftFriseeRowMossCrestMaterials(on: root)
    }

    private static func addAIKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAIKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFriseeRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIKStems(on root: SCNNode) {
        if root.childNode(withName: "htAIKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFriseeRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAIKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFriseeRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAIKBees(on root: SCNNode) {
        if root.childNode(withName: "htAIKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFriseeRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIKDew(on root: SCNNode) {
        if root.childNode(withName: "htAIKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFriseeRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAIKGrass(on root: SCNNode) {
        if root.childNode(withName: "htAIKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFriseeRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAIKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAIKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFriseeRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIKStone(on root: SCNNode) {
        if root.childNode(withName: "htAIKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFriseeRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIKSoil(on root: SCNNode) {
        if root.childNode(withName: "htAIKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFriseeRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIKCloth(on root: SCNNode) {
        if root.childNode(withName: "htAIKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFriseeRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIKBase(on root: SCNNode) {
        if root.childNode(withName: "htAIKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFriseeRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIKShadow(on root: SCNNode) {
        if root.childNode(withName: "htAIKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFriseeRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFriseeRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
