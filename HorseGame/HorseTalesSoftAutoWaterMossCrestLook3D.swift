import SceneKit
import UIKit

/// Soft HT SoftAutoWaterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAutoWaterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVJBlooms(on: root)
        addAVJStems(on: root)
        addAVJLeaves(on: root)
        addAVJBees(on: root)
        addAVJDew(on: root)
        addAVJGrass(on: root)
        addAVJButterfly(on: root)
        addAVJStone(on: root)
        addAVJSoil(on: root)
        addAVJCloth(on: root)
        addAVJBase(on: root)
        addAVJShadow(on: root)
        polishSoftAutoWaterMossCrestMaterials(on: root)
    }

    private static func addAVJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAutoWaterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVJStems(on root: SCNNode) {
        if root.childNode(withName: "htAVJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAutoWaterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAutoWaterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVJBees(on root: SCNNode) {
        if root.childNode(withName: "htAVJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAutoWaterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVJDew(on root: SCNNode) {
        if root.childNode(withName: "htAVJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAutoWaterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVJGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAutoWaterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAutoWaterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVJStone(on root: SCNNode) {
        if root.childNode(withName: "htAVJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAutoWaterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVJSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAutoWaterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVJCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAutoWaterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVJBase(on root: SCNNode) {
        if root.childNode(withName: "htAVJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAutoWaterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVJShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAutoWaterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAutoWaterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
