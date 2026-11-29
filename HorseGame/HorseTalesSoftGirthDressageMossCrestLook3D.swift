import SceneKit
import UIKit

/// Soft HT SoftGirthDressageMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthDressageMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVJBlooms(on: root)
        addHVJStems(on: root)
        addHVJLeaves(on: root)
        addHVJBees(on: root)
        addHVJDew(on: root)
        addHVJGrass(on: root)
        addHVJButterfly(on: root)
        addHVJStone(on: root)
        addHVJSoil(on: root)
        addHVJCloth(on: root)
        addHVJBase(on: root)
        addHVJShadow(on: root)
        polishSoftGirthDressageMossCrestMaterials(on: root)
    }

    private static func addHVJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthDressageMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVJStems(on root: SCNNode) {
        if root.childNode(withName: "htHVJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthDressageMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthDressageMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVJBees(on root: SCNNode) {
        if root.childNode(withName: "htHVJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthDressageMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVJDew(on root: SCNNode) {
        if root.childNode(withName: "htHVJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthDressageMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthDressageMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthDressageMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVJStone(on root: SCNNode) {
        if root.childNode(withName: "htHVJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthDressageMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGirthDressageMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGirthDressageMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVJBase(on root: SCNNode) {
        if root.childNode(withName: "htHVJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGirthDressageMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGirthDressageMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthDressageMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
