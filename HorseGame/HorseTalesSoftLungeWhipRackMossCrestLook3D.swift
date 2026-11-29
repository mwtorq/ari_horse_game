import SceneKit
import UIKit

/// Soft HT SoftLungeWhipRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLungeWhipRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRKBlooms(on: root)
        addFRKStems(on: root)
        addFRKLeaves(on: root)
        addFRKBees(on: root)
        addFRKDew(on: root)
        addFRKGrass(on: root)
        addFRKButterfly(on: root)
        addFRKStone(on: root)
        addFRKSoil(on: root)
        addFRKCloth(on: root)
        addFRKBase(on: root)
        addFRKShadow(on: root)
        polishSoftLungeWhipRackMossCrestMaterials(on: root)
    }

    private static func addFRKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLungeWhipRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRKStems(on root: SCNNode) {
        if root.childNode(withName: "htFRKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLungeWhipRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLungeWhipRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRKBees(on root: SCNNode) {
        if root.childNode(withName: "htFRKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLungeWhipRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRKDew(on root: SCNNode) {
        if root.childNode(withName: "htFRKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLungeWhipRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLungeWhipRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLungeWhipRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRKStone(on root: SCNNode) {
        if root.childNode(withName: "htFRKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLungeWhipRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLungeWhipRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLungeWhipRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRKBase(on root: SCNNode) {
        if root.childNode(withName: "htFRKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLungeWhipRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLungeWhipRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLungeWhipRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
