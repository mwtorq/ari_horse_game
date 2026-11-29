import SceneKit
import UIKit

/// Soft HT SoftLidHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKALBlooms(on: root)
        addKALStems(on: root)
        addKALLeaves(on: root)
        addKALBees(on: root)
        addKALDew(on: root)
        addKALGrass(on: root)
        addKALButterfly(on: root)
        addKALStone(on: root)
        addKALSoil(on: root)
        addKALCloth(on: root)
        addKALBase(on: root)
        addKALShadow(on: root)
        polishSoftLidHangerMossCrestMaterials(on: root)
    }

    private static func addKALBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKALBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKALBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKALStems(on root: SCNNode) {
        if root.childNode(withName: "htKALStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKALStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKALLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKALLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKALLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKALBees(on root: SCNNode) {
        if root.childNode(withName: "htKALBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKALBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKALDew(on root: SCNNode) {
        if root.childNode(withName: "htKALDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKALDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKALGrass(on root: SCNNode) {
        if root.childNode(withName: "htKALGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKALGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKALButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKALButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKALButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKALStone(on root: SCNNode) {
        if root.childNode(withName: "htKALStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKALStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKALSoil(on root: SCNNode) {
        if root.childNode(withName: "htKALSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKALSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLidHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKALCloth(on root: SCNNode) {
        if root.childNode(withName: "htKALCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKALCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLidHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKALBase(on root: SCNNode) {
        if root.childNode(withName: "htKALBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKALBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLidHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKALShadow(on root: SCNNode) {
        if root.childNode(withName: "htKALShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKALShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLidHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
