import SceneKit
import UIKit

/// Soft HT SoftCapSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWKBlooms(on: root)
        addJWKStems(on: root)
        addJWKLeaves(on: root)
        addJWKBees(on: root)
        addJWKDew(on: root)
        addJWKGrass(on: root)
        addJWKButterfly(on: root)
        addJWKStone(on: root)
        addJWKSoil(on: root)
        addJWKCloth(on: root)
        addJWKBase(on: root)
        addJWKShadow(on: root)
        polishSoftCapSprayMossCrestMaterials(on: root)
    }

    private static func addJWKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWKStems(on root: SCNNode) {
        if root.childNode(withName: "htJWKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWKBees(on root: SCNNode) {
        if root.childNode(withName: "htJWKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWKDew(on root: SCNNode) {
        if root.childNode(withName: "htJWKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWKStone(on root: SCNNode) {
        if root.childNode(withName: "htJWKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCapSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCapSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWKBase(on root: SCNNode) {
        if root.childNode(withName: "htJWKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCapSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCapSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
