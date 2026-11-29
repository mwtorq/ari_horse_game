import SceneKit
import UIKit

/// Soft HT SoftCropSoapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropSoapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIAJBlooms(on: root)
        addIAJStems(on: root)
        addIAJLeaves(on: root)
        addIAJBees(on: root)
        addIAJDew(on: root)
        addIAJGrass(on: root)
        addIAJButterfly(on: root)
        addIAJStone(on: root)
        addIAJSoil(on: root)
        addIAJCloth(on: root)
        addIAJBase(on: root)
        addIAJShadow(on: root)
        polishSoftCropSoapBarnMossCrestMaterials(on: root)
    }

    private static func addIAJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIAJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropSoapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAJStems(on root: SCNNode) {
        if root.childNode(withName: "htIAJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropSoapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIAJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropSoapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIAJBees(on root: SCNNode) {
        if root.childNode(withName: "htIAJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropSoapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAJDew(on root: SCNNode) {
        if root.childNode(withName: "htIAJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropSoapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIAJGrass(on root: SCNNode) {
        if root.childNode(withName: "htIAJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropSoapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIAJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIAJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropSoapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAJStone(on root: SCNNode) {
        if root.childNode(withName: "htIAJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropSoapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAJSoil(on root: SCNNode) {
        if root.childNode(withName: "htIAJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCropSoapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAJCloth(on root: SCNNode) {
        if root.childNode(withName: "htIAJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCropSoapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAJBase(on root: SCNNode) {
        if root.childNode(withName: "htIAJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCropSoapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAJShadow(on root: SCNNode) {
        if root.childNode(withName: "htIAJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCropSoapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropSoapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
