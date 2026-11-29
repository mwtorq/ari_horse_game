import SceneKit
import UIKit

/// Soft HT SoftMulatoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMulatoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMumBlooms(on: root)
        addMumStems(on: root)
        addMumLeaves(on: root)
        addMumBees(on: root)
        addMumDew(on: root)
        addMumGrass(on: root)
        addMumButterfly(on: root)
        addMumStone(on: root)
        addMumSoil(on: root)
        addMumCloth(on: root)
        addMumBase(on: root)
        addMumShadow(on: root)
        polishSoftMulatoCrestMaterials(on: root)
    }

    private static func addMumBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMumBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMumBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMulatoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMumStems(on root: SCNNode) {
        if root.childNode(withName: "htMumStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMumStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMulatoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMumLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMumLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMumLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMulatoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMumBees(on root: SCNNode) {
        if root.childNode(withName: "htMumBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMumBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMulatoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMumDew(on root: SCNNode) {
        if root.childNode(withName: "htMumDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMumDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMulatoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMumGrass(on root: SCNNode) {
        if root.childNode(withName: "htMumGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMumGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMulatoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMumButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMumButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMumButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMulatoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMumStone(on root: SCNNode) {
        if root.childNode(withName: "htMumStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMumStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMulatoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMumSoil(on root: SCNNode) {
        if root.childNode(withName: "htMumSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMumSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMulatoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMumCloth(on root: SCNNode) {
        if root.childNode(withName: "htMumCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMumCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMulatoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMumBase(on root: SCNNode) {
        if root.childNode(withName: "htMumBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMumBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMulatoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMumShadow(on root: SCNNode) {
        if root.childNode(withName: "htMumShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMumShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMulatoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMulatoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
