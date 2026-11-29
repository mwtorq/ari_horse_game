import SceneKit
import UIKit

/// Soft HT SoftSeaUrchinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeaUrchinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUekBlooms(on: root)
        addUekStems(on: root)
        addUekLeaves(on: root)
        addUekBees(on: root)
        addUekDew(on: root)
        addUekGrass(on: root)
        addUekButterfly(on: root)
        addUekStone(on: root)
        addUekSoil(on: root)
        addUekCloth(on: root)
        addUekBase(on: root)
        addUekShadow(on: root)
        polishSoftSeaUrchinMossCrestMaterials(on: root)
    }

    private static func addUekBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUekBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUekBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeaUrchinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUekStems(on root: SCNNode) {
        if root.childNode(withName: "htUekStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUekStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeaUrchinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUekLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUekLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUekLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeaUrchinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUekBees(on root: SCNNode) {
        if root.childNode(withName: "htUekBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUekBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeaUrchinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUekDew(on root: SCNNode) {
        if root.childNode(withName: "htUekDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUekDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeaUrchinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUekGrass(on root: SCNNode) {
        if root.childNode(withName: "htUekGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUekGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeaUrchinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUekButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUekButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUekButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeaUrchinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUekStone(on root: SCNNode) {
        if root.childNode(withName: "htUekStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUekStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeaUrchinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUekSoil(on root: SCNNode) {
        if root.childNode(withName: "htUekSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUekSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeaUrchinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUekCloth(on root: SCNNode) {
        if root.childNode(withName: "htUekCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUekCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeaUrchinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUekBase(on root: SCNNode) {
        if root.childNode(withName: "htUekBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUekBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeaUrchinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUekShadow(on root: SCNNode) {
        if root.childNode(withName: "htUekShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUekShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeaUrchinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeaUrchinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
