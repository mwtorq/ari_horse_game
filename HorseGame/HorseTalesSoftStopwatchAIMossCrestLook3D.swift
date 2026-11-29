import SceneKit
import UIKit

/// Soft HT SoftStopwatchAIMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStopwatchAIMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFKBlooms(on: root)
        addGFKStems(on: root)
        addGFKLeaves(on: root)
        addGFKBees(on: root)
        addGFKDew(on: root)
        addGFKGrass(on: root)
        addGFKButterfly(on: root)
        addGFKStone(on: root)
        addGFKSoil(on: root)
        addGFKCloth(on: root)
        addGFKBase(on: root)
        addGFKShadow(on: root)
        polishSoftStopwatchAIMossCrestMaterials(on: root)
    }

    private static func addGFKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStopwatchAIMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFKStems(on root: SCNNode) {
        if root.childNode(withName: "htGFKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStopwatchAIMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStopwatchAIMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFKBees(on root: SCNNode) {
        if root.childNode(withName: "htGFKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStopwatchAIMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFKDew(on root: SCNNode) {
        if root.childNode(withName: "htGFKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStopwatchAIMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStopwatchAIMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStopwatchAIMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFKStone(on root: SCNNode) {
        if root.childNode(withName: "htGFKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStopwatchAIMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStopwatchAIMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStopwatchAIMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFKBase(on root: SCNNode) {
        if root.childNode(withName: "htGFKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStopwatchAIMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStopwatchAIMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStopwatchAIMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
