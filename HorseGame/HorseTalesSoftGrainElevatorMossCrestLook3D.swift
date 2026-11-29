import SceneKit
import UIKit

/// Soft HT SoftGrainElevatorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainElevatorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUBBlooms(on: root)
        addGUBStems(on: root)
        addGUBLeaves(on: root)
        addGUBBees(on: root)
        addGUBDew(on: root)
        addGUBGrass(on: root)
        addGUBButterfly(on: root)
        addGUBStone(on: root)
        addGUBSoil(on: root)
        addGUBCloth(on: root)
        addGUBBase(on: root)
        addGUBShadow(on: root)
        polishSoftGrainElevatorMossCrestMaterials(on: root)
    }

    private static func addGUBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainElevatorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUBStems(on root: SCNNode) {
        if root.childNode(withName: "htGUBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainElevatorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainElevatorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUBBees(on root: SCNNode) {
        if root.childNode(withName: "htGUBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainElevatorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUBDew(on root: SCNNode) {
        if root.childNode(withName: "htGUBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainElevatorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainElevatorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainElevatorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUBStone(on root: SCNNode) {
        if root.childNode(withName: "htGUBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainElevatorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrainElevatorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrainElevatorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUBBase(on root: SCNNode) {
        if root.childNode(withName: "htGUBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrainElevatorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrainElevatorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainElevatorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
