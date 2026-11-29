import SceneKit
import UIKit

/// Soft HT SoftSavory accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSavoryLook3D {

    static func applyAll(on root: SCNNode) {
        addSvrBlooms(on: root)
        addSvrStems(on: root)
        addSvrLeaves(on: root)
        addSvrBees(on: root)
        addSvrDew(on: root)
        addSvrGrass(on: root)
        addSvrButterfly(on: root)
        addSvrStone(on: root)
        addSvrSoil(on: root)
        addSvrCloth(on: root)
        addSvrBase(on: root)
        addSvrShadow(on: root)
        polishSoftSavoryMaterials(on: root)
    }

    private static func addSvrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSvrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSavoryBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvrStems(on root: SCNNode) {
        if root.childNode(withName: "htSvrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSavoryStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSvrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSvrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSavoryLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSvrBees(on root: SCNNode) {
        if root.childNode(withName: "htSvrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSavoryBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvrDew(on root: SCNNode) {
        if root.childNode(withName: "htSvrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSavoryDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSvrGrass(on root: SCNNode) {
        if root.childNode(withName: "htSvrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSavoryGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSvrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSvrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSavoryButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvrStone(on root: SCNNode) {
        if root.childNode(withName: "htSvrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSavoryStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSvrSoil(on root: SCNNode) {
        if root.childNode(withName: "htSvrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSavorySoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvrCloth(on root: SCNNode) {
        if root.childNode(withName: "htSvrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSavoryCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvrBase(on root: SCNNode) {
        if root.childNode(withName: "htSvrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSavoryBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvrShadow(on root: SCNNode) {
        if root.childNode(withName: "htSvrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSavoryShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSavoryMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
