import SceneKit
import UIKit

/// Soft HT SoftPicnicTableMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPicnicTableMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUejBlooms(on: root)
        addUejStems(on: root)
        addUejLeaves(on: root)
        addUejBees(on: root)
        addUejDew(on: root)
        addUejGrass(on: root)
        addUejButterfly(on: root)
        addUejStone(on: root)
        addUejSoil(on: root)
        addUejCloth(on: root)
        addUejBase(on: root)
        addUejShadow(on: root)
        polishSoftPicnicTableMossCrestMaterials(on: root)
    }

    private static func addUejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUejBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPicnicTableMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUejStems(on root: SCNNode) {
        if root.childNode(withName: "htUejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUejStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPicnicTableMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUejLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPicnicTableMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUejBees(on root: SCNNode) {
        if root.childNode(withName: "htUejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUejBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPicnicTableMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUejDew(on root: SCNNode) {
        if root.childNode(withName: "htUejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUejDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPicnicTableMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUejGrass(on root: SCNNode) {
        if root.childNode(withName: "htUejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUejGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPicnicTableMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUejButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPicnicTableMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUejStone(on root: SCNNode) {
        if root.childNode(withName: "htUejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUejStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPicnicTableMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUejSoil(on root: SCNNode) {
        if root.childNode(withName: "htUejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUejSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPicnicTableMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUejCloth(on root: SCNNode) {
        if root.childNode(withName: "htUejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUejCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPicnicTableMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUejBase(on root: SCNNode) {
        if root.childNode(withName: "htUejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUejBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPicnicTableMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUejShadow(on root: SCNNode) {
        if root.childNode(withName: "htUejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUejShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPicnicTableMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPicnicTableMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
