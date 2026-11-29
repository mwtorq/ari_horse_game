import SceneKit
import UIKit

/// Soft HT SoftReaperBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReaperBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMyyBlooms(on: root)
        addMyyStems(on: root)
        addMyyLeaves(on: root)
        addMyyBees(on: root)
        addMyyDew(on: root)
        addMyyGrass(on: root)
        addMyyButterfly(on: root)
        addMyyStone(on: root)
        addMyySoil(on: root)
        addMyyCloth(on: root)
        addMyyBase(on: root)
        addMyyShadow(on: root)
        polishSoftReaperBloomCrestMaterials(on: root)
    }

    private static func addMyyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMyyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMyyBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softReaperBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMyyStems(on root: SCNNode) {
        if root.childNode(withName: "htMyyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMyyStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softReaperBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMyyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMyyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMyyLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softReaperBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMyyBees(on root: SCNNode) {
        if root.childNode(withName: "htMyyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMyyBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softReaperBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMyyDew(on root: SCNNode) {
        if root.childNode(withName: "htMyyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMyyDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softReaperBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMyyGrass(on root: SCNNode) {
        if root.childNode(withName: "htMyyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMyyGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softReaperBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMyyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMyyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMyyButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softReaperBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMyyStone(on root: SCNNode) {
        if root.childNode(withName: "htMyyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMyyStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softReaperBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMyySoil(on root: SCNNode) {
        if root.childNode(withName: "htMyySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMyySoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReaperBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMyyCloth(on root: SCNNode) {
        if root.childNode(withName: "htMyyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMyyCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReaperBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMyyBase(on root: SCNNode) {
        if root.childNode(withName: "htMyyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMyyBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReaperBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMyyShadow(on root: SCNNode) {
        if root.childNode(withName: "htMyyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMyyShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReaperBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReaperBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
