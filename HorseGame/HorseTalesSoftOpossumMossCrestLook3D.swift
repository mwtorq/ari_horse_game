import SceneKit
import UIKit

/// Soft HT SoftOpossumMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOpossumMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZfpBlooms(on: root)
        addZfpStems(on: root)
        addZfpLeaves(on: root)
        addZfpBees(on: root)
        addZfpDew(on: root)
        addZfpGrass(on: root)
        addZfpButterfly(on: root)
        addZfpStone(on: root)
        addZfpSoil(on: root)
        addZfpCloth(on: root)
        addZfpBase(on: root)
        addZfpShadow(on: root)
        polishSoftOpossumMossCrestMaterials(on: root)
    }

    private static func addZfpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZfpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOpossumMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZfpStems(on root: SCNNode) {
        if root.childNode(withName: "htZfpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOpossumMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZfpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZfpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOpossumMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZfpBees(on root: SCNNode) {
        if root.childNode(withName: "htZfpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOpossumMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZfpDew(on root: SCNNode) {
        if root.childNode(withName: "htZfpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOpossumMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZfpGrass(on root: SCNNode) {
        if root.childNode(withName: "htZfpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOpossumMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZfpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZfpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOpossumMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZfpStone(on root: SCNNode) {
        if root.childNode(withName: "htZfpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOpossumMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZfpSoil(on root: SCNNode) {
        if root.childNode(withName: "htZfpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOpossumMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZfpCloth(on root: SCNNode) {
        if root.childNode(withName: "htZfpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOpossumMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZfpBase(on root: SCNNode) {
        if root.childNode(withName: "htZfpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOpossumMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZfpShadow(on root: SCNNode) {
        if root.childNode(withName: "htZfpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOpossumMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOpossumMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
