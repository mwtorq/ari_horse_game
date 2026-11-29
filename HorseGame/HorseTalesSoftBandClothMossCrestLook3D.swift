import SceneKit
import UIKit

/// Soft HT SoftBandClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMJBlooms(on: root)
        addKMJStems(on: root)
        addKMJLeaves(on: root)
        addKMJBees(on: root)
        addKMJDew(on: root)
        addKMJGrass(on: root)
        addKMJButterfly(on: root)
        addKMJStone(on: root)
        addKMJSoil(on: root)
        addKMJCloth(on: root)
        addKMJBase(on: root)
        addKMJShadow(on: root)
        polishSoftBandClothMossCrestMaterials(on: root)
    }

    private static func addKMJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMJStems(on root: SCNNode) {
        if root.childNode(withName: "htKMJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMJBees(on root: SCNNode) {
        if root.childNode(withName: "htKMJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMJDew(on root: SCNNode) {
        if root.childNode(withName: "htKMJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMJGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMJStone(on root: SCNNode) {
        if root.childNode(withName: "htKMJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMJSoil(on root: SCNNode) {
        if root.childNode(withName: "htKMJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBandClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMJCloth(on root: SCNNode) {
        if root.childNode(withName: "htKMJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBandClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMJBase(on root: SCNNode) {
        if root.childNode(withName: "htKMJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBandClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMJShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBandClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
