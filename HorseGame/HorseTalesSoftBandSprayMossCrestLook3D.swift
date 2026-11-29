import SceneKit
import UIKit

/// Soft HT SoftBandSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMKBlooms(on: root)
        addKMKStems(on: root)
        addKMKLeaves(on: root)
        addKMKBees(on: root)
        addKMKDew(on: root)
        addKMKGrass(on: root)
        addKMKButterfly(on: root)
        addKMKStone(on: root)
        addKMKSoil(on: root)
        addKMKCloth(on: root)
        addKMKBase(on: root)
        addKMKShadow(on: root)
        polishSoftBandSprayMossCrestMaterials(on: root)
    }

    private static func addKMKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMKStems(on root: SCNNode) {
        if root.childNode(withName: "htKMKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMKBees(on root: SCNNode) {
        if root.childNode(withName: "htKMKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMKDew(on root: SCNNode) {
        if root.childNode(withName: "htKMKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMKGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMKStone(on root: SCNNode) {
        if root.childNode(withName: "htKMKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMKSoil(on root: SCNNode) {
        if root.childNode(withName: "htKMKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMKCloth(on root: SCNNode) {
        if root.childNode(withName: "htKMKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMKBase(on root: SCNNode) {
        if root.childNode(withName: "htKMKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMKShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
