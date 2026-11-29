import SceneKit
import UIKit

/// Soft HT SoftStallKitDoorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitDoorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJMBlooms(on: root)
        addHJMStems(on: root)
        addHJMLeaves(on: root)
        addHJMBees(on: root)
        addHJMDew(on: root)
        addHJMGrass(on: root)
        addHJMButterfly(on: root)
        addHJMStone(on: root)
        addHJMSoil(on: root)
        addHJMCloth(on: root)
        addHJMBase(on: root)
        addHJMShadow(on: root)
        polishSoftStallKitDoorMossCrestMaterials(on: root)
    }

    private static func addHJMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitDoorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJMStems(on root: SCNNode) {
        if root.childNode(withName: "htHJMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitDoorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitDoorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJMBees(on root: SCNNode) {
        if root.childNode(withName: "htHJMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitDoorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJMDew(on root: SCNNode) {
        if root.childNode(withName: "htHJMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitDoorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitDoorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitDoorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJMStone(on root: SCNNode) {
        if root.childNode(withName: "htHJMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitDoorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStallKitDoorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStallKitDoorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJMBase(on root: SCNNode) {
        if root.childNode(withName: "htHJMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStallKitDoorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStallKitDoorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitDoorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
