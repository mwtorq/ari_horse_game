import SceneKit
import UIKit

/// Soft HT SoftStallKitLightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitLightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJKBlooms(on: root)
        addHJKStems(on: root)
        addHJKLeaves(on: root)
        addHJKBees(on: root)
        addHJKDew(on: root)
        addHJKGrass(on: root)
        addHJKButterfly(on: root)
        addHJKStone(on: root)
        addHJKSoil(on: root)
        addHJKCloth(on: root)
        addHJKBase(on: root)
        addHJKShadow(on: root)
        polishSoftStallKitLightMossCrestMaterials(on: root)
    }

    private static func addHJKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitLightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJKStems(on root: SCNNode) {
        if root.childNode(withName: "htHJKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitLightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitLightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJKBees(on root: SCNNode) {
        if root.childNode(withName: "htHJKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitLightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJKDew(on root: SCNNode) {
        if root.childNode(withName: "htHJKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitLightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitLightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitLightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJKStone(on root: SCNNode) {
        if root.childNode(withName: "htHJKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitLightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStallKitLightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStallKitLightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJKBase(on root: SCNNode) {
        if root.childNode(withName: "htHJKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStallKitLightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStallKitLightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitLightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
