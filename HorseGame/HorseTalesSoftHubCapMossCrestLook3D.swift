import SceneKit
import UIKit

/// Soft HT SoftHubCapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHubCapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWKBlooms(on: root)
        addBWKStems(on: root)
        addBWKLeaves(on: root)
        addBWKBees(on: root)
        addBWKDew(on: root)
        addBWKGrass(on: root)
        addBWKButterfly(on: root)
        addBWKStone(on: root)
        addBWKSoil(on: root)
        addBWKCloth(on: root)
        addBWKBase(on: root)
        addBWKShadow(on: root)
        polishSoftHubCapMossCrestMaterials(on: root)
    }

    private static func addBWKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHubCapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWKStems(on root: SCNNode) {
        if root.childNode(withName: "htBWKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHubCapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHubCapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWKBees(on root: SCNNode) {
        if root.childNode(withName: "htBWKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHubCapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWKDew(on root: SCNNode) {
        if root.childNode(withName: "htBWKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHubCapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHubCapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHubCapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWKStone(on root: SCNNode) {
        if root.childNode(withName: "htBWKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHubCapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHubCapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHubCapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWKBase(on root: SCNNode) {
        if root.childNode(withName: "htBWKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHubCapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHubCapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHubCapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
