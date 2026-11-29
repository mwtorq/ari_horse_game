import SceneKit
import UIKit

/// Soft HT SoftFlourBinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlourBinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUKBlooms(on: root)
        addDUKStems(on: root)
        addDUKLeaves(on: root)
        addDUKBees(on: root)
        addDUKDew(on: root)
        addDUKGrass(on: root)
        addDUKButterfly(on: root)
        addDUKStone(on: root)
        addDUKSoil(on: root)
        addDUKCloth(on: root)
        addDUKBase(on: root)
        addDUKShadow(on: root)
        polishSoftFlourBinMossCrestMaterials(on: root)
    }

    private static func addDUKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlourBinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUKStems(on root: SCNNode) {
        if root.childNode(withName: "htDUKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlourBinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlourBinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUKBees(on root: SCNNode) {
        if root.childNode(withName: "htDUKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlourBinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUKDew(on root: SCNNode) {
        if root.childNode(withName: "htDUKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlourBinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlourBinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlourBinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUKStone(on root: SCNNode) {
        if root.childNode(withName: "htDUKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlourBinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDUKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlourBinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDUKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlourBinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUKBase(on root: SCNNode) {
        if root.childNode(withName: "htDUKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlourBinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlourBinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlourBinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
