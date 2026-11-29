import SceneKit
import UIKit

/// Soft HT SoftVetKitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBBBlooms(on: root)
        addBBBStems(on: root)
        addBBBLeaves(on: root)
        addBBBBees(on: root)
        addBBBDew(on: root)
        addBBBGrass(on: root)
        addBBBButterfly(on: root)
        addBBBStone(on: root)
        addBBBSoil(on: root)
        addBBBCloth(on: root)
        addBBBBase(on: root)
        addBBBShadow(on: root)
        polishSoftVetKitMossCrestMaterials(on: root)
    }

    private static func addBBBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBBStems(on root: SCNNode) {
        if root.childNode(withName: "htBBBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBBBees(on root: SCNNode) {
        if root.childNode(withName: "htBBBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBBDew(on root: SCNNode) {
        if root.childNode(withName: "htBBBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBBStone(on root: SCNNode) {
        if root.childNode(withName: "htBBBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVetKitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVetKitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBBBase(on root: SCNNode) {
        if root.childNode(withName: "htBBBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVetKitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVetKitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
