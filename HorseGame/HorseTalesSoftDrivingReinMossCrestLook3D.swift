import SceneKit
import UIKit

/// Soft HT SoftDrivingReinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrivingReinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVVBlooms(on: root)
        addBVVStems(on: root)
        addBVVLeaves(on: root)
        addBVVBees(on: root)
        addBVVDew(on: root)
        addBVVGrass(on: root)
        addBVVButterfly(on: root)
        addBVVStone(on: root)
        addBVVSoil(on: root)
        addBVVCloth(on: root)
        addBVVBase(on: root)
        addBVVShadow(on: root)
        polishSoftDrivingReinMossCrestMaterials(on: root)
    }

    private static func addBVVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrivingReinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVVStems(on root: SCNNode) {
        if root.childNode(withName: "htBVVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrivingReinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrivingReinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVVBees(on root: SCNNode) {
        if root.childNode(withName: "htBVVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrivingReinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVVDew(on root: SCNNode) {
        if root.childNode(withName: "htBVVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrivingReinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrivingReinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrivingReinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVVStone(on root: SCNNode) {
        if root.childNode(withName: "htBVVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrivingReinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDrivingReinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDrivingReinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVVBase(on root: SCNNode) {
        if root.childNode(withName: "htBVVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDrivingReinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDrivingReinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrivingReinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
