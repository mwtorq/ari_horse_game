import SceneKit
import UIKit

/// Soft HT SoftSquareBaleBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSquareBaleBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPKBlooms(on: root)
        addFPKStems(on: root)
        addFPKLeaves(on: root)
        addFPKBees(on: root)
        addFPKDew(on: root)
        addFPKGrass(on: root)
        addFPKButterfly(on: root)
        addFPKStone(on: root)
        addFPKSoil(on: root)
        addFPKCloth(on: root)
        addFPKBase(on: root)
        addFPKShadow(on: root)
        polishSoftSquareBaleBarnMossCrestMaterials(on: root)
    }

    private static func addFPKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSquareBaleBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPKStems(on root: SCNNode) {
        if root.childNode(withName: "htFPKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSquareBaleBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSquareBaleBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPKBees(on root: SCNNode) {
        if root.childNode(withName: "htFPKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSquareBaleBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPKDew(on root: SCNNode) {
        if root.childNode(withName: "htFPKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSquareBaleBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSquareBaleBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSquareBaleBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPKStone(on root: SCNNode) {
        if root.childNode(withName: "htFPKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSquareBaleBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSquareBaleBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSquareBaleBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPKBase(on root: SCNNode) {
        if root.childNode(withName: "htFPKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSquareBaleBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSquareBaleBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSquareBaleBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
