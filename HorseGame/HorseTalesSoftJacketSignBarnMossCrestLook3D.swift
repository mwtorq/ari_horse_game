import SceneKit
import UIKit

/// Soft HT SoftJacketSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJKBlooms(on: root)
        addIJKStems(on: root)
        addIJKLeaves(on: root)
        addIJKBees(on: root)
        addIJKDew(on: root)
        addIJKGrass(on: root)
        addIJKButterfly(on: root)
        addIJKStone(on: root)
        addIJKSoil(on: root)
        addIJKCloth(on: root)
        addIJKBase(on: root)
        addIJKShadow(on: root)
        polishSoftJacketSignBarnMossCrestMaterials(on: root)
    }

    private static func addIJKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJKStems(on root: SCNNode) {
        if root.childNode(withName: "htIJKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJKBees(on root: SCNNode) {
        if root.childNode(withName: "htIJKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJKDew(on root: SCNNode) {
        if root.childNode(withName: "htIJKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJKGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJKStone(on root: SCNNode) {
        if root.childNode(withName: "htIJKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJKSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJacketSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJKCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJacketSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJKBase(on root: SCNNode) {
        if root.childNode(withName: "htIJKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJacketSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJKShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJacketSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
