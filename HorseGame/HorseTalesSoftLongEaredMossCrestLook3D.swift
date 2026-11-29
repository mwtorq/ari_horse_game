import SceneKit
import UIKit

/// Soft HT SoftLongEaredMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLongEaredMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKMBlooms(on: root)
        addBKMStems(on: root)
        addBKMLeaves(on: root)
        addBKMBees(on: root)
        addBKMDew(on: root)
        addBKMGrass(on: root)
        addBKMButterfly(on: root)
        addBKMStone(on: root)
        addBKMSoil(on: root)
        addBKMCloth(on: root)
        addBKMBase(on: root)
        addBKMShadow(on: root)
        polishSoftLongEaredMossCrestMaterials(on: root)
    }

    private static func addBKMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLongEaredMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKMStems(on root: SCNNode) {
        if root.childNode(withName: "htBKMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLongEaredMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLongEaredMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKMBees(on root: SCNNode) {
        if root.childNode(withName: "htBKMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLongEaredMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKMDew(on root: SCNNode) {
        if root.childNode(withName: "htBKMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLongEaredMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLongEaredMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLongEaredMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKMStone(on root: SCNNode) {
        if root.childNode(withName: "htBKMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLongEaredMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLongEaredMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLongEaredMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKMBase(on root: SCNNode) {
        if root.childNode(withName: "htBKMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLongEaredMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLongEaredMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLongEaredMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
