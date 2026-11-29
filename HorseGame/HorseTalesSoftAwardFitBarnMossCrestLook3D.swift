import SceneKit
import UIKit

/// Soft HT SoftAwardFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJAKBlooms(on: root)
        addJAKStems(on: root)
        addJAKLeaves(on: root)
        addJAKBees(on: root)
        addJAKDew(on: root)
        addJAKGrass(on: root)
        addJAKButterfly(on: root)
        addJAKStone(on: root)
        addJAKSoil(on: root)
        addJAKCloth(on: root)
        addJAKBase(on: root)
        addJAKShadow(on: root)
        polishSoftAwardFitBarnMossCrestMaterials(on: root)
    }

    private static func addJAKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJAKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAKStems(on root: SCNNode) {
        if root.childNode(withName: "htJAKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJAKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJAKBees(on root: SCNNode) {
        if root.childNode(withName: "htJAKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAKDew(on root: SCNNode) {
        if root.childNode(withName: "htJAKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJAKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJAKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJAKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJAKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAKStone(on root: SCNNode) {
        if root.childNode(withName: "htJAKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJAKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAwardFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJAKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAwardFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAKBase(on root: SCNNode) {
        if root.childNode(withName: "htJAKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAwardFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJAKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAwardFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
