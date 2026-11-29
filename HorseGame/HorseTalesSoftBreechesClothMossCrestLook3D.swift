import SceneKit
import UIKit

/// Soft HT SoftBreechesClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHWBlooms(on: root)
        addIHWStems(on: root)
        addIHWLeaves(on: root)
        addIHWBees(on: root)
        addIHWDew(on: root)
        addIHWGrass(on: root)
        addIHWButterfly(on: root)
        addIHWStone(on: root)
        addIHWSoil(on: root)
        addIHWCloth(on: root)
        addIHWBase(on: root)
        addIHWShadow(on: root)
        polishSoftBreechesClothMossCrestMaterials(on: root)
    }

    private static func addIHWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHWStems(on root: SCNNode) {
        if root.childNode(withName: "htIHWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHWBees(on root: SCNNode) {
        if root.childNode(withName: "htIHWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHWDew(on root: SCNNode) {
        if root.childNode(withName: "htIHWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHWStone(on root: SCNNode) {
        if root.childNode(withName: "htIHWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBreechesClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBreechesClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHWBase(on root: SCNNode) {
        if root.childNode(withName: "htIHWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBreechesClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBreechesClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
