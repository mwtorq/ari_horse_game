import SceneKit
import UIKit

/// Soft HT SoftElectricFenceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftElectricFenceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXKBlooms(on: root)
        addFXKStems(on: root)
        addFXKLeaves(on: root)
        addFXKBees(on: root)
        addFXKDew(on: root)
        addFXKGrass(on: root)
        addFXKButterfly(on: root)
        addFXKStone(on: root)
        addFXKSoil(on: root)
        addFXKCloth(on: root)
        addFXKBase(on: root)
        addFXKShadow(on: root)
        polishSoftElectricFenceBarnMossCrestMaterials(on: root)
    }

    private static func addFXKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softElectricFenceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXKStems(on root: SCNNode) {
        if root.childNode(withName: "htFXKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softElectricFenceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softElectricFenceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXKBees(on root: SCNNode) {
        if root.childNode(withName: "htFXKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softElectricFenceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXKDew(on root: SCNNode) {
        if root.childNode(withName: "htFXKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softElectricFenceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softElectricFenceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softElectricFenceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXKStone(on root: SCNNode) {
        if root.childNode(withName: "htFXKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softElectricFenceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softElectricFenceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softElectricFenceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXKBase(on root: SCNNode) {
        if root.childNode(withName: "htFXKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softElectricFenceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softElectricFenceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftElectricFenceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
