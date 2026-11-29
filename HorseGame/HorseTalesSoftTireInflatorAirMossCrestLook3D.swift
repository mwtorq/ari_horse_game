import SceneKit
import UIKit

/// Soft HT SoftTireInflatorAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTireInflatorAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELKBlooms(on: root)
        addELKStems(on: root)
        addELKLeaves(on: root)
        addELKBees(on: root)
        addELKDew(on: root)
        addELKGrass(on: root)
        addELKButterfly(on: root)
        addELKStone(on: root)
        addELKSoil(on: root)
        addELKCloth(on: root)
        addELKBase(on: root)
        addELKShadow(on: root)
        polishSoftTireInflatorAirMossCrestMaterials(on: root)
    }

    private static func addELKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTireInflatorAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELKStems(on root: SCNNode) {
        if root.childNode(withName: "htELKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTireInflatorAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTireInflatorAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELKBees(on root: SCNNode) {
        if root.childNode(withName: "htELKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTireInflatorAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELKDew(on root: SCNNode) {
        if root.childNode(withName: "htELKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTireInflatorAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELKGrass(on root: SCNNode) {
        if root.childNode(withName: "htELKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTireInflatorAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTireInflatorAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELKStone(on root: SCNNode) {
        if root.childNode(withName: "htELKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTireInflatorAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELKSoil(on root: SCNNode) {
        if root.childNode(withName: "htELKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTireInflatorAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELKCloth(on root: SCNNode) {
        if root.childNode(withName: "htELKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTireInflatorAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELKBase(on root: SCNNode) {
        if root.childNode(withName: "htELKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTireInflatorAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELKShadow(on root: SCNNode) {
        if root.childNode(withName: "htELKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTireInflatorAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTireInflatorAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
