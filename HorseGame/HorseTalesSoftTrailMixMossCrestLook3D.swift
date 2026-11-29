import SceneKit
import UIKit

/// Soft HT SoftTrailMixMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailMixMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYqiBlooms(on: root)
        addYqiStems(on: root)
        addYqiLeaves(on: root)
        addYqiBees(on: root)
        addYqiDew(on: root)
        addYqiGrass(on: root)
        addYqiButterfly(on: root)
        addYqiStone(on: root)
        addYqiSoil(on: root)
        addYqiCloth(on: root)
        addYqiBase(on: root)
        addYqiShadow(on: root)
        polishSoftTrailMixMossCrestMaterials(on: root)
    }

    private static func addYqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailMixMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYqiStems(on root: SCNNode) {
        if root.childNode(withName: "htYqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailMixMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailMixMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYqiBees(on root: SCNNode) {
        if root.childNode(withName: "htYqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailMixMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYqiDew(on root: SCNNode) {
        if root.childNode(withName: "htYqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailMixMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htYqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailMixMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailMixMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYqiStone(on root: SCNNode) {
        if root.childNode(withName: "htYqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailMixMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htYqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailMixMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htYqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailMixMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYqiBase(on root: SCNNode) {
        if root.childNode(withName: "htYqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailMixMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htYqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailMixMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailMixMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
