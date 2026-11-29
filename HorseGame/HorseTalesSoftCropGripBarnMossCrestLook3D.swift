import SceneKit
import UIKit

/// Soft HT SoftCropGripBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropGripBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIAWBlooms(on: root)
        addIAWStems(on: root)
        addIAWLeaves(on: root)
        addIAWBees(on: root)
        addIAWDew(on: root)
        addIAWGrass(on: root)
        addIAWButterfly(on: root)
        addIAWStone(on: root)
        addIAWSoil(on: root)
        addIAWCloth(on: root)
        addIAWBase(on: root)
        addIAWShadow(on: root)
        polishSoftCropGripBarnMossCrestMaterials(on: root)
    }

    private static func addIAWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIAWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropGripBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAWStems(on root: SCNNode) {
        if root.childNode(withName: "htIAWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropGripBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIAWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropGripBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIAWBees(on root: SCNNode) {
        if root.childNode(withName: "htIAWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropGripBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAWDew(on root: SCNNode) {
        if root.childNode(withName: "htIAWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropGripBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIAWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIAWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropGripBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIAWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIAWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropGripBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAWStone(on root: SCNNode) {
        if root.childNode(withName: "htIAWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropGripBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIAWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCropGripBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIAWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCropGripBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAWBase(on root: SCNNode) {
        if root.childNode(withName: "htIAWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCropGripBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIAWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCropGripBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropGripBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
