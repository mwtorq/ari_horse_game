import SceneKit
import UIKit

/// Soft HT SoftTongsVBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTongsVBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYKBlooms(on: root)
        addEYKStems(on: root)
        addEYKLeaves(on: root)
        addEYKBees(on: root)
        addEYKDew(on: root)
        addEYKGrass(on: root)
        addEYKButterfly(on: root)
        addEYKStone(on: root)
        addEYKSoil(on: root)
        addEYKCloth(on: root)
        addEYKBase(on: root)
        addEYKShadow(on: root)
        polishSoftTongsVBitMossCrestMaterials(on: root)
    }

    private static func addEYKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTongsVBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYKStems(on root: SCNNode) {
        if root.childNode(withName: "htEYKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTongsVBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTongsVBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYKBees(on root: SCNNode) {
        if root.childNode(withName: "htEYKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTongsVBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYKDew(on root: SCNNode) {
        if root.childNode(withName: "htEYKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTongsVBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYKGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTongsVBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTongsVBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYKStone(on root: SCNNode) {
        if root.childNode(withName: "htEYKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTongsVBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYKSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTongsVBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYKCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTongsVBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYKBase(on root: SCNNode) {
        if root.childNode(withName: "htEYKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTongsVBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYKShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTongsVBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTongsVBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
