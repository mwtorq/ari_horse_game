import SceneKit
import UIKit

/// Soft HT SoftVibrationPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVibrationPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMJBlooms(on: root)
        addEMJStems(on: root)
        addEMJLeaves(on: root)
        addEMJBees(on: root)
        addEMJDew(on: root)
        addEMJGrass(on: root)
        addEMJButterfly(on: root)
        addEMJStone(on: root)
        addEMJSoil(on: root)
        addEMJCloth(on: root)
        addEMJBase(on: root)
        addEMJShadow(on: root)
        polishSoftVibrationPadMossCrestMaterials(on: root)
    }

    private static func addEMJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softVibrationPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMJStems(on root: SCNNode) {
        if root.childNode(withName: "htEMJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softVibrationPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softVibrationPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMJBees(on root: SCNNode) {
        if root.childNode(withName: "htEMJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softVibrationPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMJDew(on root: SCNNode) {
        if root.childNode(withName: "htEMJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softVibrationPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMJGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softVibrationPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softVibrationPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMJStone(on root: SCNNode) {
        if root.childNode(withName: "htEMJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softVibrationPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMJSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softVibrationPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMJCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softVibrationPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMJBase(on root: SCNNode) {
        if root.childNode(withName: "htEMJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softVibrationPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMJShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softVibrationPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVibrationPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
