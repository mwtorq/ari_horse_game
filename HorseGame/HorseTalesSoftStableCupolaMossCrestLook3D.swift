import SceneKit
import UIKit

/// Soft HT SoftStableCupolaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableCupolaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQKBlooms(on: root)
        addGQKStems(on: root)
        addGQKLeaves(on: root)
        addGQKBees(on: root)
        addGQKDew(on: root)
        addGQKGrass(on: root)
        addGQKButterfly(on: root)
        addGQKStone(on: root)
        addGQKSoil(on: root)
        addGQKCloth(on: root)
        addGQKBase(on: root)
        addGQKShadow(on: root)
        polishSoftStableCupolaMossCrestMaterials(on: root)
    }

    private static func addGQKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableCupolaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQKStems(on root: SCNNode) {
        if root.childNode(withName: "htGQKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableCupolaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableCupolaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQKBees(on root: SCNNode) {
        if root.childNode(withName: "htGQKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableCupolaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQKDew(on root: SCNNode) {
        if root.childNode(withName: "htGQKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableCupolaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableCupolaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableCupolaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQKStone(on root: SCNNode) {
        if root.childNode(withName: "htGQKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableCupolaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableCupolaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableCupolaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQKBase(on root: SCNNode) {
        if root.childNode(withName: "htGQKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableCupolaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableCupolaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableCupolaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
