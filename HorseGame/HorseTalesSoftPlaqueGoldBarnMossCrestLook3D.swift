import SceneKit
import UIKit

/// Soft HT SoftPlaqueGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXKBlooms(on: root)
        addIXKStems(on: root)
        addIXKLeaves(on: root)
        addIXKBees(on: root)
        addIXKDew(on: root)
        addIXKGrass(on: root)
        addIXKButterfly(on: root)
        addIXKStone(on: root)
        addIXKSoil(on: root)
        addIXKCloth(on: root)
        addIXKBase(on: root)
        addIXKShadow(on: root)
        polishSoftPlaqueGoldBarnMossCrestMaterials(on: root)
    }

    private static func addIXKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXKStems(on root: SCNNode) {
        if root.childNode(withName: "htIXKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXKBees(on root: SCNNode) {
        if root.childNode(withName: "htIXKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXKDew(on root: SCNNode) {
        if root.childNode(withName: "htIXKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXKGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXKStone(on root: SCNNode) {
        if root.childNode(withName: "htIXKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXKSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlaqueGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXKCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlaqueGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXKBase(on root: SCNNode) {
        if root.childNode(withName: "htIXKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlaqueGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXKShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlaqueGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
