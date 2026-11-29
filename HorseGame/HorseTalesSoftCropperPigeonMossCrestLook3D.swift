import SceneKit
import UIKit

/// Soft HT SoftCropperPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropperPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOVBlooms(on: root)
        addBOVStems(on: root)
        addBOVLeaves(on: root)
        addBOVBees(on: root)
        addBOVDew(on: root)
        addBOVGrass(on: root)
        addBOVButterfly(on: root)
        addBOVStone(on: root)
        addBOVSoil(on: root)
        addBOVCloth(on: root)
        addBOVBase(on: root)
        addBOVShadow(on: root)
        polishSoftCropperPigeonMossCrestMaterials(on: root)
    }

    private static func addBOVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOVBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropperPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOVStems(on root: SCNNode) {
        if root.childNode(withName: "htBOVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOVStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropperPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOVLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropperPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOVBees(on root: SCNNode) {
        if root.childNode(withName: "htBOVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOVBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropperPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOVDew(on root: SCNNode) {
        if root.childNode(withName: "htBOVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOVDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropperPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOVGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropperPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOVButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropperPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOVStone(on root: SCNNode) {
        if root.childNode(withName: "htBOVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOVStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropperPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBOVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOVSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCropperPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBOVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOVCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCropperPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOVBase(on root: SCNNode) {
        if root.childNode(withName: "htBOVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOVBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCropperPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOVShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCropperPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropperPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
