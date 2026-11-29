import SceneKit
import UIKit

/// Soft HT SoftBuckleFrameMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleFrameMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKPKBlooms(on: root)
        addKPKStems(on: root)
        addKPKLeaves(on: root)
        addKPKBees(on: root)
        addKPKDew(on: root)
        addKPKGrass(on: root)
        addKPKButterfly(on: root)
        addKPKStone(on: root)
        addKPKSoil(on: root)
        addKPKCloth(on: root)
        addKPKBase(on: root)
        addKPKShadow(on: root)
        polishSoftBuckleFrameMossCrestMaterials(on: root)
    }

    private static func addKPKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKPKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleFrameMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPKStems(on root: SCNNode) {
        if root.childNode(withName: "htKPKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleFrameMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKPKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleFrameMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKPKBees(on root: SCNNode) {
        if root.childNode(withName: "htKPKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleFrameMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPKDew(on root: SCNNode) {
        if root.childNode(withName: "htKPKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleFrameMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKPKGrass(on root: SCNNode) {
        if root.childNode(withName: "htKPKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleFrameMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKPKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKPKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleFrameMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPKStone(on root: SCNNode) {
        if root.childNode(withName: "htKPKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleFrameMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPKSoil(on root: SCNNode) {
        if root.childNode(withName: "htKPKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBuckleFrameMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPKCloth(on root: SCNNode) {
        if root.childNode(withName: "htKPKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBuckleFrameMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPKBase(on root: SCNNode) {
        if root.childNode(withName: "htKPKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBuckleFrameMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPKShadow(on root: SCNNode) {
        if root.childNode(withName: "htKPKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBuckleFrameMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleFrameMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
