import SceneKit
import UIKit

/// Soft HT SoftTieLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILOBlooms(on: root)
        addILOStems(on: root)
        addILOLeaves(on: root)
        addILOBees(on: root)
        addILODew(on: root)
        addILOGrass(on: root)
        addILOButterfly(on: root)
        addILOStone(on: root)
        addILOSoil(on: root)
        addILOCloth(on: root)
        addILOBase(on: root)
        addILOShadow(on: root)
        polishSoftTieLabelMossCrestMaterials(on: root)
    }

    private static func addILOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILOStems(on root: SCNNode) {
        if root.childNode(withName: "htILOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htILOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILOBees(on root: SCNNode) {
        if root.childNode(withName: "htILOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILODew(on root: SCNNode) {
        if root.childNode(withName: "htILODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILOGrass(on root: SCNNode) {
        if root.childNode(withName: "htILOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILOStone(on root: SCNNode) {
        if root.childNode(withName: "htILOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILOSoil(on root: SCNNode) {
        if root.childNode(withName: "htILOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTieLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILOCloth(on root: SCNNode) {
        if root.childNode(withName: "htILOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTieLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILOBase(on root: SCNNode) {
        if root.childNode(withName: "htILOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTieLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILOShadow(on root: SCNNode) {
        if root.childNode(withName: "htILOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTieLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
