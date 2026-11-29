import SceneKit
import UIKit

/// Soft HT SoftChopSawMetalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChopSawMetalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWKBlooms(on: root)
        addEWKStems(on: root)
        addEWKLeaves(on: root)
        addEWKBees(on: root)
        addEWKDew(on: root)
        addEWKGrass(on: root)
        addEWKButterfly(on: root)
        addEWKStone(on: root)
        addEWKSoil(on: root)
        addEWKCloth(on: root)
        addEWKBase(on: root)
        addEWKShadow(on: root)
        polishSoftChopSawMetalMossCrestMaterials(on: root)
    }

    private static func addEWKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softChopSawMetalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWKStems(on root: SCNNode) {
        if root.childNode(withName: "htEWKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softChopSawMetalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softChopSawMetalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWKBees(on root: SCNNode) {
        if root.childNode(withName: "htEWKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softChopSawMetalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWKDew(on root: SCNNode) {
        if root.childNode(withName: "htEWKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softChopSawMetalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWKGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softChopSawMetalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softChopSawMetalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWKStone(on root: SCNNode) {
        if root.childNode(withName: "htEWKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softChopSawMetalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWKSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChopSawMetalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWKCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChopSawMetalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWKBase(on root: SCNNode) {
        if root.childNode(withName: "htEWKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChopSawMetalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWKShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChopSawMetalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChopSawMetalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
