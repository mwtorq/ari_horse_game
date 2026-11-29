import SceneKit
import UIKit

/// Soft HT SoftScuffleHoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScuffleHoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMJBlooms(on: root)
        addDMJStems(on: root)
        addDMJLeaves(on: root)
        addDMJBees(on: root)
        addDMJDew(on: root)
        addDMJGrass(on: root)
        addDMJButterfly(on: root)
        addDMJStone(on: root)
        addDMJSoil(on: root)
        addDMJCloth(on: root)
        addDMJBase(on: root)
        addDMJShadow(on: root)
        polishSoftScuffleHoeMossCrestMaterials(on: root)
    }

    private static func addDMJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMJBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softScuffleHoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMJStems(on root: SCNNode) {
        if root.childNode(withName: "htDMJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMJStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softScuffleHoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMJLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softScuffleHoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMJBees(on root: SCNNode) {
        if root.childNode(withName: "htDMJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMJBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softScuffleHoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMJDew(on root: SCNNode) {
        if root.childNode(withName: "htDMJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMJDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softScuffleHoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMJGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softScuffleHoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMJButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softScuffleHoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMJStone(on root: SCNNode) {
        if root.childNode(withName: "htDMJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMJStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softScuffleHoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMJSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScuffleHoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMJCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScuffleHoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMJBase(on root: SCNNode) {
        if root.childNode(withName: "htDMJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMJBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScuffleHoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMJShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScuffleHoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScuffleHoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
