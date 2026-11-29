import SceneKit
import UIKit

/// Soft HT SoftStrawBaleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrawBaleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUKBlooms(on: root)
        addAUKStems(on: root)
        addAUKLeaves(on: root)
        addAUKBees(on: root)
        addAUKDew(on: root)
        addAUKGrass(on: root)
        addAUKButterfly(on: root)
        addAUKStone(on: root)
        addAUKSoil(on: root)
        addAUKCloth(on: root)
        addAUKBase(on: root)
        addAUKShadow(on: root)
        polishSoftStrawBaleMossCrestMaterials(on: root)
    }

    private static func addAUKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrawBaleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUKStems(on root: SCNNode) {
        if root.childNode(withName: "htAUKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrawBaleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrawBaleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUKBees(on root: SCNNode) {
        if root.childNode(withName: "htAUKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrawBaleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUKDew(on root: SCNNode) {
        if root.childNode(withName: "htAUKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrawBaleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUKGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrawBaleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrawBaleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUKStone(on root: SCNNode) {
        if root.childNode(withName: "htAUKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrawBaleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUKSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrawBaleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUKCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrawBaleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUKBase(on root: SCNNode) {
        if root.childNode(withName: "htAUKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrawBaleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUKShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrawBaleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrawBaleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
