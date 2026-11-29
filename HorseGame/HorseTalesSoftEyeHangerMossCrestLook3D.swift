import SceneKit
import UIKit

/// Soft HT SoftEyeHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFJBlooms(on: root)
        addKFJStems(on: root)
        addKFJLeaves(on: root)
        addKFJBees(on: root)
        addKFJDew(on: root)
        addKFJGrass(on: root)
        addKFJButterfly(on: root)
        addKFJStone(on: root)
        addKFJSoil(on: root)
        addKFJCloth(on: root)
        addKFJBase(on: root)
        addKFJShadow(on: root)
        polishSoftEyeHangerMossCrestMaterials(on: root)
    }

    private static func addKFJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFJStems(on root: SCNNode) {
        if root.childNode(withName: "htKFJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFJBees(on root: SCNNode) {
        if root.childNode(withName: "htKFJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFJDew(on root: SCNNode) {
        if root.childNode(withName: "htKFJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFJGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFJStone(on root: SCNNode) {
        if root.childNode(withName: "htKFJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFJSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEyeHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFJCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEyeHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFJBase(on root: SCNNode) {
        if root.childNode(withName: "htKFJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEyeHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFJShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEyeHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
