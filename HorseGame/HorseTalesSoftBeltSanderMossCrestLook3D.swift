import SceneKit
import UIKit

/// Soft HT SoftBeltSanderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeltSanderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJBBlooms(on: root)
        addDJBStems(on: root)
        addDJBLeaves(on: root)
        addDJBBees(on: root)
        addDJBDew(on: root)
        addDJBGrass(on: root)
        addDJBButterfly(on: root)
        addDJBStone(on: root)
        addDJBSoil(on: root)
        addDJBCloth(on: root)
        addDJBBase(on: root)
        addDJBShadow(on: root)
        polishSoftBeltSanderMossCrestMaterials(on: root)
    }

    private static func addDJBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJBBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeltSanderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJBStems(on root: SCNNode) {
        if root.childNode(withName: "htDJBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJBStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeltSanderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJBLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeltSanderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJBBees(on root: SCNNode) {
        if root.childNode(withName: "htDJBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJBBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeltSanderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJBDew(on root: SCNNode) {
        if root.childNode(withName: "htDJBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJBDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeltSanderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJBGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeltSanderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJBButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeltSanderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJBStone(on root: SCNNode) {
        if root.childNode(withName: "htDJBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJBStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeltSanderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJBSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBeltSanderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJBCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBeltSanderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJBBase(on root: SCNNode) {
        if root.childNode(withName: "htDJBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJBBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBeltSanderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJBShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBeltSanderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeltSanderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
