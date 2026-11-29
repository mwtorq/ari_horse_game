import SceneKit
import UIKit

/// Soft HT SoftActivatorWipeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftActivatorWipeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESKBlooms(on: root)
        addESKStems(on: root)
        addESKLeaves(on: root)
        addESKBees(on: root)
        addESKDew(on: root)
        addESKGrass(on: root)
        addESKButterfly(on: root)
        addESKStone(on: root)
        addESKSoil(on: root)
        addESKCloth(on: root)
        addESKBase(on: root)
        addESKShadow(on: root)
        polishSoftActivatorWipeMossCrestMaterials(on: root)
    }

    private static func addESKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softActivatorWipeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESKStems(on root: SCNNode) {
        if root.childNode(withName: "htESKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softActivatorWipeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softActivatorWipeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESKBees(on root: SCNNode) {
        if root.childNode(withName: "htESKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softActivatorWipeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESKDew(on root: SCNNode) {
        if root.childNode(withName: "htESKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softActivatorWipeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESKGrass(on root: SCNNode) {
        if root.childNode(withName: "htESKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softActivatorWipeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softActivatorWipeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESKStone(on root: SCNNode) {
        if root.childNode(withName: "htESKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softActivatorWipeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESKSoil(on root: SCNNode) {
        if root.childNode(withName: "htESKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softActivatorWipeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESKCloth(on root: SCNNode) {
        if root.childNode(withName: "htESKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softActivatorWipeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESKBase(on root: SCNNode) {
        if root.childNode(withName: "htESKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softActivatorWipeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESKShadow(on root: SCNNode) {
        if root.childNode(withName: "htESKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softActivatorWipeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftActivatorWipeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
