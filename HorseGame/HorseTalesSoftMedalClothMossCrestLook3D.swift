import SceneKit
import UIKit

/// Soft HT SoftMedalClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQJBlooms(on: root)
        addIQJStems(on: root)
        addIQJLeaves(on: root)
        addIQJBees(on: root)
        addIQJDew(on: root)
        addIQJGrass(on: root)
        addIQJButterfly(on: root)
        addIQJStone(on: root)
        addIQJSoil(on: root)
        addIQJCloth(on: root)
        addIQJBase(on: root)
        addIQJShadow(on: root)
        polishSoftMedalClothMossCrestMaterials(on: root)
    }

    private static func addIQJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQJStems(on root: SCNNode) {
        if root.childNode(withName: "htIQJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQJBees(on root: SCNNode) {
        if root.childNode(withName: "htIQJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQJDew(on root: SCNNode) {
        if root.childNode(withName: "htIQJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQJGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQJStone(on root: SCNNode) {
        if root.childNode(withName: "htIQJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQJSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMedalClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQJCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMedalClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQJBase(on root: SCNNode) {
        if root.childNode(withName: "htIQJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMedalClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQJShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMedalClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
