import SceneKit
import UIKit

/// Soft HT SoftStarFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQKBlooms(on: root)
        addJQKStems(on: root)
        addJQKLeaves(on: root)
        addJQKBees(on: root)
        addJQKDew(on: root)
        addJQKGrass(on: root)
        addJQKButterfly(on: root)
        addJQKStone(on: root)
        addJQKSoil(on: root)
        addJQKCloth(on: root)
        addJQKBase(on: root)
        addJQKShadow(on: root)
        polishSoftStarFitBarnMossCrestMaterials(on: root)
    }

    private static func addJQKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQKStems(on root: SCNNode) {
        if root.childNode(withName: "htJQKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQKBees(on root: SCNNode) {
        if root.childNode(withName: "htJQKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQKDew(on root: SCNNode) {
        if root.childNode(withName: "htJQKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQKStone(on root: SCNNode) {
        if root.childNode(withName: "htJQKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStarFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStarFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQKBase(on root: SCNNode) {
        if root.childNode(withName: "htJQKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStarFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStarFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
