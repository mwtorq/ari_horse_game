import SceneKit
import UIKit

/// Soft HT SoftStarchSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarchSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZKBlooms(on: root)
        addDZKStems(on: root)
        addDZKLeaves(on: root)
        addDZKBees(on: root)
        addDZKDew(on: root)
        addDZKGrass(on: root)
        addDZKButterfly(on: root)
        addDZKStone(on: root)
        addDZKSoil(on: root)
        addDZKCloth(on: root)
        addDZKBase(on: root)
        addDZKShadow(on: root)
        polishSoftStarchSprayMossCrestMaterials(on: root)
    }

    private static func addDZKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarchSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZKStems(on root: SCNNode) {
        if root.childNode(withName: "htDZKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarchSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarchSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZKBees(on root: SCNNode) {
        if root.childNode(withName: "htDZKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarchSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZKDew(on root: SCNNode) {
        if root.childNode(withName: "htDZKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarchSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarchSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarchSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZKStone(on root: SCNNode) {
        if root.childNode(withName: "htDZKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarchSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarchSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarchSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZKBase(on root: SCNNode) {
        if root.childNode(withName: "htDZKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarchSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarchSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarchSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
