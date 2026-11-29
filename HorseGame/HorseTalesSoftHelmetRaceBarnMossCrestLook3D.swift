import SceneKit
import UIKit

/// Soft HT SoftHelmetRaceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetRaceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNKBlooms(on: root)
        addGNKStems(on: root)
        addGNKLeaves(on: root)
        addGNKBees(on: root)
        addGNKDew(on: root)
        addGNKGrass(on: root)
        addGNKButterfly(on: root)
        addGNKStone(on: root)
        addGNKSoil(on: root)
        addGNKCloth(on: root)
        addGNKBase(on: root)
        addGNKShadow(on: root)
        polishSoftHelmetRaceBarnMossCrestMaterials(on: root)
    }

    private static func addGNKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetRaceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNKStems(on root: SCNNode) {
        if root.childNode(withName: "htGNKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetRaceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetRaceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNKBees(on root: SCNNode) {
        if root.childNode(withName: "htGNKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetRaceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNKDew(on root: SCNNode) {
        if root.childNode(withName: "htGNKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetRaceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetRaceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetRaceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNKStone(on root: SCNNode) {
        if root.childNode(withName: "htGNKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetRaceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetRaceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetRaceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNKBase(on root: SCNNode) {
        if root.childNode(withName: "htGNKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetRaceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetRaceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetRaceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
