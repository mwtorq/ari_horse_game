import SceneKit
import UIKit

/// Soft HT SoftBreechesHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIIGBlooms(on: root)
        addIIGStems(on: root)
        addIIGLeaves(on: root)
        addIIGBees(on: root)
        addIIGDew(on: root)
        addIIGGrass(on: root)
        addIIGButterfly(on: root)
        addIIGStone(on: root)
        addIIGSoil(on: root)
        addIIGCloth(on: root)
        addIIGBase(on: root)
        addIIGShadow(on: root)
        polishSoftBreechesHangerMossCrestMaterials(on: root)
    }

    private static func addIIGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIIGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIGStems(on root: SCNNode) {
        if root.childNode(withName: "htIIGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIIGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIIGBees(on root: SCNNode) {
        if root.childNode(withName: "htIIGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIGDew(on root: SCNNode) {
        if root.childNode(withName: "htIIGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIIGGrass(on root: SCNNode) {
        if root.childNode(withName: "htIIGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIIGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIIGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIGStone(on root: SCNNode) {
        if root.childNode(withName: "htIIGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIGSoil(on root: SCNNode) {
        if root.childNode(withName: "htIIGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBreechesHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIGCloth(on root: SCNNode) {
        if root.childNode(withName: "htIIGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBreechesHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIGBase(on root: SCNNode) {
        if root.childNode(withName: "htIIGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBreechesHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIGShadow(on root: SCNNode) {
        if root.childNode(withName: "htIIGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBreechesHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
