import SceneKit
import UIKit

/// Soft HT SoftRockGardenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRockGardenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQKBlooms(on: root)
        addAQKStems(on: root)
        addAQKLeaves(on: root)
        addAQKBees(on: root)
        addAQKDew(on: root)
        addAQKGrass(on: root)
        addAQKButterfly(on: root)
        addAQKStone(on: root)
        addAQKSoil(on: root)
        addAQKCloth(on: root)
        addAQKBase(on: root)
        addAQKShadow(on: root)
        polishSoftRockGardenMossCrestMaterials(on: root)
    }

    private static func addAQKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRockGardenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQKStems(on root: SCNNode) {
        if root.childNode(withName: "htAQKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRockGardenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRockGardenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQKBees(on root: SCNNode) {
        if root.childNode(withName: "htAQKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRockGardenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQKDew(on root: SCNNode) {
        if root.childNode(withName: "htAQKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRockGardenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQKGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRockGardenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRockGardenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQKStone(on root: SCNNode) {
        if root.childNode(withName: "htAQKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRockGardenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQKSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRockGardenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQKCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRockGardenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQKBase(on root: SCNNode) {
        if root.childNode(withName: "htAQKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRockGardenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQKShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRockGardenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRockGardenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
