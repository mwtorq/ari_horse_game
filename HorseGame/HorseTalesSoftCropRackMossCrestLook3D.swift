import SceneKit
import UIKit

/// Soft HT SoftCropRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBEJBlooms(on: root)
        addBEJStems(on: root)
        addBEJLeaves(on: root)
        addBEJBees(on: root)
        addBEJDew(on: root)
        addBEJGrass(on: root)
        addBEJButterfly(on: root)
        addBEJStone(on: root)
        addBEJSoil(on: root)
        addBEJCloth(on: root)
        addBEJBase(on: root)
        addBEJShadow(on: root)
        polishSoftCropRackMossCrestMaterials(on: root)
    }

    private static func addBEJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBEJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEJBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEJStems(on root: SCNNode) {
        if root.childNode(withName: "htBEJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEJStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBEJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEJLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBEJBees(on root: SCNNode) {
        if root.childNode(withName: "htBEJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEJBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEJDew(on root: SCNNode) {
        if root.childNode(withName: "htBEJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEJDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBEJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBEJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEJGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBEJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBEJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEJButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEJStone(on root: SCNNode) {
        if root.childNode(withName: "htBEJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEJStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBEJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEJSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCropRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBEJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEJCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCropRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEJBase(on root: SCNNode) {
        if root.childNode(withName: "htBEJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEJBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCropRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBEJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEJShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCropRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
