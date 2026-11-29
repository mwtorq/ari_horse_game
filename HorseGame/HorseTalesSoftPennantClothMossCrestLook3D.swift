import SceneKit
import UIKit

/// Soft HT SoftPennantClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVJBlooms(on: root)
        addIVJStems(on: root)
        addIVJLeaves(on: root)
        addIVJBees(on: root)
        addIVJDew(on: root)
        addIVJGrass(on: root)
        addIVJButterfly(on: root)
        addIVJStone(on: root)
        addIVJSoil(on: root)
        addIVJCloth(on: root)
        addIVJBase(on: root)
        addIVJShadow(on: root)
        polishSoftPennantClothMossCrestMaterials(on: root)
    }

    private static func addIVJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVJStems(on root: SCNNode) {
        if root.childNode(withName: "htIVJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVJBees(on root: SCNNode) {
        if root.childNode(withName: "htIVJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVJDew(on root: SCNNode) {
        if root.childNode(withName: "htIVJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVJGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVJStone(on root: SCNNode) {
        if root.childNode(withName: "htIVJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVJSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPennantClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVJCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPennantClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVJBase(on root: SCNNode) {
        if root.childNode(withName: "htIVJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPennantClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVJShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPennantClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
