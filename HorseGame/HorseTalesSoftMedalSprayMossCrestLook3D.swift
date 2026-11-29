import SceneKit
import UIKit

/// Soft HT SoftMedalSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQKBlooms(on: root)
        addIQKStems(on: root)
        addIQKLeaves(on: root)
        addIQKBees(on: root)
        addIQKDew(on: root)
        addIQKGrass(on: root)
        addIQKButterfly(on: root)
        addIQKStone(on: root)
        addIQKSoil(on: root)
        addIQKCloth(on: root)
        addIQKBase(on: root)
        addIQKShadow(on: root)
        polishSoftMedalSprayMossCrestMaterials(on: root)
    }

    private static func addIQKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQKStems(on root: SCNNode) {
        if root.childNode(withName: "htIQKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQKBees(on root: SCNNode) {
        if root.childNode(withName: "htIQKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQKDew(on root: SCNNode) {
        if root.childNode(withName: "htIQKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQKGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQKStone(on root: SCNNode) {
        if root.childNode(withName: "htIQKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQKSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMedalSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQKCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMedalSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQKBase(on root: SCNNode) {
        if root.childNode(withName: "htIQKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMedalSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQKShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMedalSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
