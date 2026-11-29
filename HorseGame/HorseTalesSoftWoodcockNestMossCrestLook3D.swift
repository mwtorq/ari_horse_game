import SceneKit
import UIKit

/// Soft HT SoftWoodcockNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodcockNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLBBlooms(on: root)
        addBLBStems(on: root)
        addBLBLeaves(on: root)
        addBLBBees(on: root)
        addBLBDew(on: root)
        addBLBGrass(on: root)
        addBLBButterfly(on: root)
        addBLBStone(on: root)
        addBLBSoil(on: root)
        addBLBCloth(on: root)
        addBLBBase(on: root)
        addBLBShadow(on: root)
        polishSoftWoodcockNestMossCrestMaterials(on: root)
    }

    private static func addBLBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodcockNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLBStems(on root: SCNNode) {
        if root.childNode(withName: "htBLBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodcockNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodcockNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLBBees(on root: SCNNode) {
        if root.childNode(withName: "htBLBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodcockNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLBDew(on root: SCNNode) {
        if root.childNode(withName: "htBLBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodcockNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodcockNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodcockNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLBStone(on root: SCNNode) {
        if root.childNode(withName: "htBLBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodcockNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWoodcockNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWoodcockNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLBBase(on root: SCNNode) {
        if root.childNode(withName: "htBLBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWoodcockNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWoodcockNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodcockNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
