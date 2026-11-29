import SceneKit
import UIKit

/// Soft HT SoftEyeClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKEZBlooms(on: root)
        addKEZStems(on: root)
        addKEZLeaves(on: root)
        addKEZBees(on: root)
        addKEZDew(on: root)
        addKEZGrass(on: root)
        addKEZButterfly(on: root)
        addKEZStone(on: root)
        addKEZSoil(on: root)
        addKEZCloth(on: root)
        addKEZBase(on: root)
        addKEZShadow(on: root)
        polishSoftEyeClothMossCrestMaterials(on: root)
    }

    private static func addKEZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKEZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEZStems(on root: SCNNode) {
        if root.childNode(withName: "htKEZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKEZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKEZBees(on root: SCNNode) {
        if root.childNode(withName: "htKEZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEZDew(on root: SCNNode) {
        if root.childNode(withName: "htKEZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKEZGrass(on root: SCNNode) {
        if root.childNode(withName: "htKEZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKEZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKEZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEZStone(on root: SCNNode) {
        if root.childNode(withName: "htKEZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEZSoil(on root: SCNNode) {
        if root.childNode(withName: "htKEZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEyeClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEZCloth(on root: SCNNode) {
        if root.childNode(withName: "htKEZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEyeClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEZBase(on root: SCNNode) {
        if root.childNode(withName: "htKEZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEyeClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEZShadow(on root: SCNNode) {
        if root.childNode(withName: "htKEZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEyeClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
