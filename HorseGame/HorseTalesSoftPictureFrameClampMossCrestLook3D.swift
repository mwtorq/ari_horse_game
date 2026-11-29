import SceneKit
import UIKit

/// Soft HT SoftPictureFrameClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPictureFrameClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHJBlooms(on: root)
        addEHJStems(on: root)
        addEHJLeaves(on: root)
        addEHJBees(on: root)
        addEHJDew(on: root)
        addEHJGrass(on: root)
        addEHJButterfly(on: root)
        addEHJStone(on: root)
        addEHJSoil(on: root)
        addEHJCloth(on: root)
        addEHJBase(on: root)
        addEHJShadow(on: root)
        polishSoftPictureFrameClampMossCrestMaterials(on: root)
    }

    private static func addEHJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPictureFrameClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHJStems(on root: SCNNode) {
        if root.childNode(withName: "htEHJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPictureFrameClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPictureFrameClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHJBees(on root: SCNNode) {
        if root.childNode(withName: "htEHJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPictureFrameClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHJDew(on root: SCNNode) {
        if root.childNode(withName: "htEHJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPictureFrameClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHJGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPictureFrameClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPictureFrameClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHJStone(on root: SCNNode) {
        if root.childNode(withName: "htEHJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPictureFrameClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHJSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPictureFrameClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHJCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPictureFrameClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHJBase(on root: SCNNode) {
        if root.childNode(withName: "htEHJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPictureFrameClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHJShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPictureFrameClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPictureFrameClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
