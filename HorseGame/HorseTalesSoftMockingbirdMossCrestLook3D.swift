import SceneKit
import UIKit

/// Soft HT SoftMockingbirdMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMockingbirdMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIKBlooms(on: root)
        addBIKStems(on: root)
        addBIKLeaves(on: root)
        addBIKBees(on: root)
        addBIKDew(on: root)
        addBIKGrass(on: root)
        addBIKButterfly(on: root)
        addBIKStone(on: root)
        addBIKSoil(on: root)
        addBIKCloth(on: root)
        addBIKBase(on: root)
        addBIKShadow(on: root)
        polishSoftMockingbirdMossCrestMaterials(on: root)
    }

    private static func addBIKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMockingbirdMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIKStems(on root: SCNNode) {
        if root.childNode(withName: "htBIKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMockingbirdMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMockingbirdMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIKBees(on root: SCNNode) {
        if root.childNode(withName: "htBIKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMockingbirdMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIKDew(on root: SCNNode) {
        if root.childNode(withName: "htBIKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMockingbirdMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMockingbirdMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMockingbirdMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIKStone(on root: SCNNode) {
        if root.childNode(withName: "htBIKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMockingbirdMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBIKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMockingbirdMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBIKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMockingbirdMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIKBase(on root: SCNNode) {
        if root.childNode(withName: "htBIKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMockingbirdMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMockingbirdMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMockingbirdMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
