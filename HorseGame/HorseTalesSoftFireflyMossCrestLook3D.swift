import SceneKit
import UIKit

/// Soft HT SoftFireflyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFireflyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPbpBlooms(on: root)
        addPbpStems(on: root)
        addPbpLeaves(on: root)
        addPbpBees(on: root)
        addPbpDew(on: root)
        addPbpGrass(on: root)
        addPbpButterfly(on: root)
        addPbpStone(on: root)
        addPbpSoil(on: root)
        addPbpCloth(on: root)
        addPbpBase(on: root)
        addPbpShadow(on: root)
        polishSoftFireflyMossCrestMaterials(on: root)
    }

    private static func addPbpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPbpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFireflyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbpStems(on root: SCNNode) {
        if root.childNode(withName: "htPbpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFireflyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPbpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPbpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFireflyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPbpBees(on root: SCNNode) {
        if root.childNode(withName: "htPbpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFireflyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbpDew(on root: SCNNode) {
        if root.childNode(withName: "htPbpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFireflyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPbpGrass(on root: SCNNode) {
        if root.childNode(withName: "htPbpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFireflyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPbpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPbpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFireflyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbpStone(on root: SCNNode) {
        if root.childNode(withName: "htPbpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFireflyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPbpSoil(on root: SCNNode) {
        if root.childNode(withName: "htPbpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFireflyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbpCloth(on root: SCNNode) {
        if root.childNode(withName: "htPbpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFireflyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbpBase(on root: SCNNode) {
        if root.childNode(withName: "htPbpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFireflyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbpShadow(on root: SCNNode) {
        if root.childNode(withName: "htPbpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFireflyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFireflyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
