import SceneKit
import UIKit

/// Soft HT SoftBreedingShedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreedingShedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASKBlooms(on: root)
        addASKStems(on: root)
        addASKLeaves(on: root)
        addASKBees(on: root)
        addASKDew(on: root)
        addASKGrass(on: root)
        addASKButterfly(on: root)
        addASKStone(on: root)
        addASKSoil(on: root)
        addASKCloth(on: root)
        addASKBase(on: root)
        addASKShadow(on: root)
        polishSoftBreedingShedMossCrestMaterials(on: root)
    }

    private static func addASKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreedingShedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASKStems(on root: SCNNode) {
        if root.childNode(withName: "htASKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreedingShedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreedingShedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASKBees(on root: SCNNode) {
        if root.childNode(withName: "htASKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreedingShedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASKDew(on root: SCNNode) {
        if root.childNode(withName: "htASKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreedingShedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASKGrass(on root: SCNNode) {
        if root.childNode(withName: "htASKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreedingShedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreedingShedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASKStone(on root: SCNNode) {
        if root.childNode(withName: "htASKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreedingShedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASKSoil(on root: SCNNode) {
        if root.childNode(withName: "htASKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreedingShedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASKCloth(on root: SCNNode) {
        if root.childNode(withName: "htASKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreedingShedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASKBase(on root: SCNNode) {
        if root.childNode(withName: "htASKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreedingShedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASKShadow(on root: SCNNode) {
        if root.childNode(withName: "htASKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreedingShedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreedingShedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
