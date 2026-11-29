import SceneKit
import UIKit

/// Soft HT SoftCentrifugeTubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCentrifugeTubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLKBlooms(on: root)
        addCLKStems(on: root)
        addCLKLeaves(on: root)
        addCLKBees(on: root)
        addCLKDew(on: root)
        addCLKGrass(on: root)
        addCLKButterfly(on: root)
        addCLKStone(on: root)
        addCLKSoil(on: root)
        addCLKCloth(on: root)
        addCLKBase(on: root)
        addCLKShadow(on: root)
        polishSoftCentrifugeTubeMossCrestMaterials(on: root)
    }

    private static func addCLKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCentrifugeTubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLKStems(on root: SCNNode) {
        if root.childNode(withName: "htCLKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCentrifugeTubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCentrifugeTubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLKBees(on root: SCNNode) {
        if root.childNode(withName: "htCLKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCentrifugeTubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLKDew(on root: SCNNode) {
        if root.childNode(withName: "htCLKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCentrifugeTubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCentrifugeTubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCentrifugeTubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLKStone(on root: SCNNode) {
        if root.childNode(withName: "htCLKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCentrifugeTubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCentrifugeTubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCentrifugeTubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLKBase(on root: SCNNode) {
        if root.childNode(withName: "htCLKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCentrifugeTubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCentrifugeTubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCentrifugeTubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
