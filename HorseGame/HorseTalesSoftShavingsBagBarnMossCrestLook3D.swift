import SceneKit
import UIKit

/// Soft HT SoftShavingsBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShavingsBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQKBlooms(on: root)
        addFQKStems(on: root)
        addFQKLeaves(on: root)
        addFQKBees(on: root)
        addFQKDew(on: root)
        addFQKGrass(on: root)
        addFQKButterfly(on: root)
        addFQKStone(on: root)
        addFQKSoil(on: root)
        addFQKCloth(on: root)
        addFQKBase(on: root)
        addFQKShadow(on: root)
        polishSoftShavingsBagBarnMossCrestMaterials(on: root)
    }

    private static func addFQKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShavingsBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQKStems(on root: SCNNode) {
        if root.childNode(withName: "htFQKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShavingsBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShavingsBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQKBees(on root: SCNNode) {
        if root.childNode(withName: "htFQKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShavingsBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQKDew(on root: SCNNode) {
        if root.childNode(withName: "htFQKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShavingsBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShavingsBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShavingsBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQKStone(on root: SCNNode) {
        if root.childNode(withName: "htFQKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShavingsBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShavingsBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShavingsBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQKBase(on root: SCNNode) {
        if root.childNode(withName: "htFQKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShavingsBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShavingsBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShavingsBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
