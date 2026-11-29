import SceneKit
import UIKit

/// Soft HT SoftGuideCoatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGuideCoatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPKBlooms(on: root)
        addEPKStems(on: root)
        addEPKLeaves(on: root)
        addEPKBees(on: root)
        addEPKDew(on: root)
        addEPKGrass(on: root)
        addEPKButterfly(on: root)
        addEPKStone(on: root)
        addEPKSoil(on: root)
        addEPKCloth(on: root)
        addEPKBase(on: root)
        addEPKShadow(on: root)
        polishSoftGuideCoatMossCrestMaterials(on: root)
    }

    private static func addEPKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGuideCoatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPKStems(on root: SCNNode) {
        if root.childNode(withName: "htEPKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGuideCoatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGuideCoatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPKBees(on root: SCNNode) {
        if root.childNode(withName: "htEPKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGuideCoatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPKDew(on root: SCNNode) {
        if root.childNode(withName: "htEPKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGuideCoatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPKGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGuideCoatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGuideCoatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPKStone(on root: SCNNode) {
        if root.childNode(withName: "htEPKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGuideCoatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPKSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGuideCoatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPKCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGuideCoatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPKBase(on root: SCNNode) {
        if root.childNode(withName: "htEPKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGuideCoatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPKShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGuideCoatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGuideCoatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
