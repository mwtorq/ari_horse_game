import SceneKit
import UIKit

/// Soft HT SoftPolyglycanVialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPolyglycanVialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFEKBlooms(on: root)
        addFEKStems(on: root)
        addFEKLeaves(on: root)
        addFEKBees(on: root)
        addFEKDew(on: root)
        addFEKGrass(on: root)
        addFEKButterfly(on: root)
        addFEKStone(on: root)
        addFEKSoil(on: root)
        addFEKCloth(on: root)
        addFEKBase(on: root)
        addFEKShadow(on: root)
        polishSoftPolyglycanVialMossCrestMaterials(on: root)
    }

    private static func addFEKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFEKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPolyglycanVialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEKStems(on root: SCNNode) {
        if root.childNode(withName: "htFEKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPolyglycanVialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFEKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPolyglycanVialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFEKBees(on root: SCNNode) {
        if root.childNode(withName: "htFEKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPolyglycanVialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEKDew(on root: SCNNode) {
        if root.childNode(withName: "htFEKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPolyglycanVialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFEKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFEKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPolyglycanVialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFEKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFEKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPolyglycanVialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEKStone(on root: SCNNode) {
        if root.childNode(withName: "htFEKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPolyglycanVialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFEKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPolyglycanVialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFEKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPolyglycanVialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEKBase(on root: SCNNode) {
        if root.childNode(withName: "htFEKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPolyglycanVialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFEKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPolyglycanVialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPolyglycanVialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
