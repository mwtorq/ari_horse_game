import SceneKit
import UIKit

/// Soft HT SoftLungingAidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLungingAidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVKBlooms(on: root)
        addBVKStems(on: root)
        addBVKLeaves(on: root)
        addBVKBees(on: root)
        addBVKDew(on: root)
        addBVKGrass(on: root)
        addBVKButterfly(on: root)
        addBVKStone(on: root)
        addBVKSoil(on: root)
        addBVKCloth(on: root)
        addBVKBase(on: root)
        addBVKShadow(on: root)
        polishSoftLungingAidMossCrestMaterials(on: root)
    }

    private static func addBVKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLungingAidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVKStems(on root: SCNNode) {
        if root.childNode(withName: "htBVKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLungingAidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLungingAidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVKBees(on root: SCNNode) {
        if root.childNode(withName: "htBVKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLungingAidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVKDew(on root: SCNNode) {
        if root.childNode(withName: "htBVKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLungingAidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLungingAidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLungingAidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVKStone(on root: SCNNode) {
        if root.childNode(withName: "htBVKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLungingAidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLungingAidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLungingAidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVKBase(on root: SCNNode) {
        if root.childNode(withName: "htBVKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLungingAidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLungingAidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLungingAidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
