import SceneKit
import UIKit

/// Soft HT SoftRockCrystalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRockCrystalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBcqBlooms(on: root)
        addBcqStems(on: root)
        addBcqLeaves(on: root)
        addBcqBees(on: root)
        addBcqDew(on: root)
        addBcqGrass(on: root)
        addBcqButterfly(on: root)
        addBcqStone(on: root)
        addBcqSoil(on: root)
        addBcqCloth(on: root)
        addBcqBase(on: root)
        addBcqShadow(on: root)
        polishSoftRockCrystalMossCrestMaterials(on: root)
    }

    private static func addBcqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBcqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcqBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRockCrystalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBcqStems(on root: SCNNode) {
        if root.childNode(withName: "htBcqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcqStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRockCrystalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBcqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBcqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcqLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRockCrystalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBcqBees(on root: SCNNode) {
        if root.childNode(withName: "htBcqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcqBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRockCrystalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBcqDew(on root: SCNNode) {
        if root.childNode(withName: "htBcqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcqDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRockCrystalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBcqGrass(on root: SCNNode) {
        if root.childNode(withName: "htBcqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcqGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRockCrystalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBcqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBcqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcqButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRockCrystalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBcqStone(on root: SCNNode) {
        if root.childNode(withName: "htBcqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcqStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRockCrystalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBcqSoil(on root: SCNNode) {
        if root.childNode(withName: "htBcqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcqSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRockCrystalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBcqCloth(on root: SCNNode) {
        if root.childNode(withName: "htBcqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcqCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRockCrystalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBcqBase(on root: SCNNode) {
        if root.childNode(withName: "htBcqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcqBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRockCrystalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBcqShadow(on root: SCNNode) {
        if root.childNode(withName: "htBcqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcqShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRockCrystalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRockCrystalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
