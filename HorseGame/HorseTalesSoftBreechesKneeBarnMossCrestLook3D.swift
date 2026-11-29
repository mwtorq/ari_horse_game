import SceneKit
import UIKit

/// Soft HT SoftBreechesKneeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesKneeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHKBlooms(on: root)
        addIHKStems(on: root)
        addIHKLeaves(on: root)
        addIHKBees(on: root)
        addIHKDew(on: root)
        addIHKGrass(on: root)
        addIHKButterfly(on: root)
        addIHKStone(on: root)
        addIHKSoil(on: root)
        addIHKCloth(on: root)
        addIHKBase(on: root)
        addIHKShadow(on: root)
        polishSoftBreechesKneeBarnMossCrestMaterials(on: root)
    }

    private static func addIHKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesKneeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHKStems(on root: SCNNode) {
        if root.childNode(withName: "htIHKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesKneeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesKneeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHKBees(on root: SCNNode) {
        if root.childNode(withName: "htIHKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesKneeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHKDew(on root: SCNNode) {
        if root.childNode(withName: "htIHKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesKneeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHKGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesKneeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesKneeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHKStone(on root: SCNNode) {
        if root.childNode(withName: "htIHKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesKneeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHKSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechesKneeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHKCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechesKneeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHKBase(on root: SCNNode) {
        if root.childNode(withName: "htIHKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechesKneeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHKShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechesKneeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesKneeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
