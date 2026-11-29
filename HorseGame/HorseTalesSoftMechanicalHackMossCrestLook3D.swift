import SceneKit
import UIKit

/// Soft HT SoftMechanicalHackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMechanicalHackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFIKBlooms(on: root)
        addFIKStems(on: root)
        addFIKLeaves(on: root)
        addFIKBees(on: root)
        addFIKDew(on: root)
        addFIKGrass(on: root)
        addFIKButterfly(on: root)
        addFIKStone(on: root)
        addFIKSoil(on: root)
        addFIKCloth(on: root)
        addFIKBase(on: root)
        addFIKShadow(on: root)
        polishSoftMechanicalHackMossCrestMaterials(on: root)
    }

    private static func addFIKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFIKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMechanicalHackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIKStems(on root: SCNNode) {
        if root.childNode(withName: "htFIKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMechanicalHackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFIKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMechanicalHackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFIKBees(on root: SCNNode) {
        if root.childNode(withName: "htFIKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMechanicalHackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIKDew(on root: SCNNode) {
        if root.childNode(withName: "htFIKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMechanicalHackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFIKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFIKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMechanicalHackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFIKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFIKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMechanicalHackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIKStone(on root: SCNNode) {
        if root.childNode(withName: "htFIKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMechanicalHackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFIKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMechanicalHackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFIKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMechanicalHackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIKBase(on root: SCNNode) {
        if root.childNode(withName: "htFIKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMechanicalHackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFIKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMechanicalHackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMechanicalHackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
