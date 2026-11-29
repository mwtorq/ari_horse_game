import SceneKit
import UIKit

/// Soft HT SoftLipPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLKBlooms(on: root)
        addKLKStems(on: root)
        addKLKLeaves(on: root)
        addKLKBees(on: root)
        addKLKDew(on: root)
        addKLKGrass(on: root)
        addKLKButterfly(on: root)
        addKLKStone(on: root)
        addKLKSoil(on: root)
        addKLKCloth(on: root)
        addKLKBase(on: root)
        addKLKShadow(on: root)
        polishSoftLipPegBarnMossCrestMaterials(on: root)
    }

    private static func addKLKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLKStems(on root: SCNNode) {
        if root.childNode(withName: "htKLKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLKBees(on root: SCNNode) {
        if root.childNode(withName: "htKLKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLKDew(on root: SCNNode) {
        if root.childNode(withName: "htKLKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLKGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLKStone(on root: SCNNode) {
        if root.childNode(withName: "htKLKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLKSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLipPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLKCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLipPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLKBase(on root: SCNNode) {
        if root.childNode(withName: "htKLKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLipPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLKShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLipPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
