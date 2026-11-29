import SceneKit
import UIKit

/// Soft HT SoftClipboardShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClipboardShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBJBlooms(on: root)
        addGBJStems(on: root)
        addGBJLeaves(on: root)
        addGBJBees(on: root)
        addGBJDew(on: root)
        addGBJGrass(on: root)
        addGBJButterfly(on: root)
        addGBJStone(on: root)
        addGBJSoil(on: root)
        addGBJCloth(on: root)
        addGBJBase(on: root)
        addGBJShadow(on: root)
        polishSoftClipboardShowMossCrestMaterials(on: root)
    }

    private static func addGBJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softClipboardShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBJStems(on root: SCNNode) {
        if root.childNode(withName: "htGBJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softClipboardShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softClipboardShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBJBees(on root: SCNNode) {
        if root.childNode(withName: "htGBJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softClipboardShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBJDew(on root: SCNNode) {
        if root.childNode(withName: "htGBJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softClipboardShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softClipboardShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softClipboardShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBJStone(on root: SCNNode) {
        if root.childNode(withName: "htGBJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softClipboardShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softClipboardShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softClipboardShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBJBase(on root: SCNNode) {
        if root.childNode(withName: "htGBJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softClipboardShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softClipboardShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClipboardShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
