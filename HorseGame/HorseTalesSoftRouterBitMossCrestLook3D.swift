import SceneKit
import UIKit

/// Soft HT SoftRouterBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRouterBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDEKBlooms(on: root)
        addDEKStems(on: root)
        addDEKLeaves(on: root)
        addDEKBees(on: root)
        addDEKDew(on: root)
        addDEKGrass(on: root)
        addDEKButterfly(on: root)
        addDEKStone(on: root)
        addDEKSoil(on: root)
        addDEKCloth(on: root)
        addDEKBase(on: root)
        addDEKShadow(on: root)
        polishSoftRouterBitMossCrestMaterials(on: root)
    }

    private static func addDEKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDEKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEKBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRouterBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEKStems(on root: SCNNode) {
        if root.childNode(withName: "htDEKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEKStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRouterBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDEKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEKLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRouterBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDEKBees(on root: SCNNode) {
        if root.childNode(withName: "htDEKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEKBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRouterBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEKDew(on root: SCNNode) {
        if root.childNode(withName: "htDEKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEKDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRouterBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDEKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDEKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEKGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRouterBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDEKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDEKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEKButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRouterBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEKStone(on root: SCNNode) {
        if root.childNode(withName: "htDEKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEKStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRouterBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDEKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEKSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRouterBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDEKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEKCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRouterBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEKBase(on root: SCNNode) {
        if root.childNode(withName: "htDEKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEKBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRouterBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDEKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEKShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRouterBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRouterBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
