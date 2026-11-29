import SceneKit
import UIKit

/// Soft HT SoftFileWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFileWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKKBlooms(on: root)
        addEKKStems(on: root)
        addEKKLeaves(on: root)
        addEKKBees(on: root)
        addEKKDew(on: root)
        addEKKGrass(on: root)
        addEKKButterfly(on: root)
        addEKKStone(on: root)
        addEKKSoil(on: root)
        addEKKCloth(on: root)
        addEKKBase(on: root)
        addEKKShadow(on: root)
        polishSoftFileWeldMossCrestMaterials(on: root)
    }

    private static func addEKKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFileWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKKStems(on root: SCNNode) {
        if root.childNode(withName: "htEKKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFileWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFileWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKKBees(on root: SCNNode) {
        if root.childNode(withName: "htEKKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFileWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKKDew(on root: SCNNode) {
        if root.childNode(withName: "htEKKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFileWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKKGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFileWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFileWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKKStone(on root: SCNNode) {
        if root.childNode(withName: "htEKKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFileWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKKSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFileWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKKCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFileWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKKBase(on root: SCNNode) {
        if root.childNode(withName: "htEKKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFileWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKKShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFileWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFileWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
