import SceneKit
import UIKit

/// Soft HT SoftSheetGageMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSheetGageMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGJBlooms(on: root)
        addEGJStems(on: root)
        addEGJLeaves(on: root)
        addEGJBees(on: root)
        addEGJDew(on: root)
        addEGJGrass(on: root)
        addEGJButterfly(on: root)
        addEGJStone(on: root)
        addEGJSoil(on: root)
        addEGJCloth(on: root)
        addEGJBase(on: root)
        addEGJShadow(on: root)
        polishSoftSheetGageMossCrestMaterials(on: root)
    }

    private static func addEGJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSheetGageMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGJStems(on root: SCNNode) {
        if root.childNode(withName: "htEGJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSheetGageMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSheetGageMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGJBees(on root: SCNNode) {
        if root.childNode(withName: "htEGJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSheetGageMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGJDew(on root: SCNNode) {
        if root.childNode(withName: "htEGJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSheetGageMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGJGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSheetGageMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSheetGageMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGJStone(on root: SCNNode) {
        if root.childNode(withName: "htEGJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSheetGageMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGJSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSheetGageMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGJCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSheetGageMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGJBase(on root: SCNNode) {
        if root.childNode(withName: "htEGJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSheetGageMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGJShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSheetGageMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSheetGageMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
