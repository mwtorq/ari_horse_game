import SceneKit
import UIKit

/// Soft HT SoftTackRoomWrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomWrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIHBlooms(on: root)
        addHIHStems(on: root)
        addHIHLeaves(on: root)
        addHIHBees(on: root)
        addHIHDew(on: root)
        addHIHGrass(on: root)
        addHIHButterfly(on: root)
        addHIHStone(on: root)
        addHIHSoil(on: root)
        addHIHCloth(on: root)
        addHIHBase(on: root)
        addHIHShadow(on: root)
        polishSoftTackRoomWrapMossCrestMaterials(on: root)
    }

    private static func addHIHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomWrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIHStems(on root: SCNNode) {
        if root.childNode(withName: "htHIHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomWrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomWrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIHBees(on root: SCNNode) {
        if root.childNode(withName: "htHIHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomWrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIHDew(on root: SCNNode) {
        if root.childNode(withName: "htHIHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomWrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomWrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomWrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIHStone(on root: SCNNode) {
        if root.childNode(withName: "htHIHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomWrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHIHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackRoomWrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHIHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackRoomWrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIHBase(on root: SCNNode) {
        if root.childNode(withName: "htHIHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackRoomWrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackRoomWrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomWrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
