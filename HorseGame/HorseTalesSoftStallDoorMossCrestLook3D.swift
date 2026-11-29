import SceneKit
import UIKit

/// Soft HT SoftStallDoorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallDoorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVquBlooms(on: root)
        addVquStems(on: root)
        addVquLeaves(on: root)
        addVquBees(on: root)
        addVquDew(on: root)
        addVquGrass(on: root)
        addVquButterfly(on: root)
        addVquStone(on: root)
        addVquSoil(on: root)
        addVquCloth(on: root)
        addVquBase(on: root)
        addVquShadow(on: root)
        polishSoftStallDoorMossCrestMaterials(on: root)
    }

    private static func addVquBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVquBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVquBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallDoorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVquStems(on root: SCNNode) {
        if root.childNode(withName: "htVquStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVquStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallDoorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVquLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVquLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVquLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallDoorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVquBees(on root: SCNNode) {
        if root.childNode(withName: "htVquBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVquBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallDoorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVquDew(on root: SCNNode) {
        if root.childNode(withName: "htVquDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVquDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallDoorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVquGrass(on root: SCNNode) {
        if root.childNode(withName: "htVquGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVquGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallDoorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVquButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVquButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVquButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallDoorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVquStone(on root: SCNNode) {
        if root.childNode(withName: "htVquStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVquStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallDoorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVquSoil(on root: SCNNode) {
        if root.childNode(withName: "htVquSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVquSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStallDoorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVquCloth(on root: SCNNode) {
        if root.childNode(withName: "htVquCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVquCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStallDoorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVquBase(on root: SCNNode) {
        if root.childNode(withName: "htVquBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVquBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStallDoorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVquShadow(on root: SCNNode) {
        if root.childNode(withName: "htVquShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVquShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStallDoorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallDoorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
