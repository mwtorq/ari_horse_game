import SceneKit
import UIKit

/// Soft HT SoftMilkHouseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMilkHouseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARLBlooms(on: root)
        addARLStems(on: root)
        addARLLeaves(on: root)
        addARLBees(on: root)
        addARLDew(on: root)
        addARLGrass(on: root)
        addARLButterfly(on: root)
        addARLStone(on: root)
        addARLSoil(on: root)
        addARLCloth(on: root)
        addARLBase(on: root)
        addARLShadow(on: root)
        polishSoftMilkHouseMossCrestMaterials(on: root)
    }

    private static func addARLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMilkHouseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARLStems(on root: SCNNode) {
        if root.childNode(withName: "htARLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMilkHouseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htARLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMilkHouseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARLBees(on root: SCNNode) {
        if root.childNode(withName: "htARLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMilkHouseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARLDew(on root: SCNNode) {
        if root.childNode(withName: "htARLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMilkHouseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARLGrass(on root: SCNNode) {
        if root.childNode(withName: "htARLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMilkHouseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMilkHouseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARLStone(on root: SCNNode) {
        if root.childNode(withName: "htARLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMilkHouseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARLSoil(on root: SCNNode) {
        if root.childNode(withName: "htARLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMilkHouseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARLCloth(on root: SCNNode) {
        if root.childNode(withName: "htARLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMilkHouseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARLBase(on root: SCNNode) {
        if root.childNode(withName: "htARLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMilkHouseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARLShadow(on root: SCNNode) {
        if root.childNode(withName: "htARLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMilkHouseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMilkHouseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
