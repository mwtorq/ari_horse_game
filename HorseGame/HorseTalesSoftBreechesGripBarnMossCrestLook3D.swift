import SceneKit
import UIKit

/// Soft HT SoftBreechesGripBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesGripBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHMBlooms(on: root)
        addIHMStems(on: root)
        addIHMLeaves(on: root)
        addIHMBees(on: root)
        addIHMDew(on: root)
        addIHMGrass(on: root)
        addIHMButterfly(on: root)
        addIHMStone(on: root)
        addIHMSoil(on: root)
        addIHMCloth(on: root)
        addIHMBase(on: root)
        addIHMShadow(on: root)
        polishSoftBreechesGripBarnMossCrestMaterials(on: root)
    }

    private static func addIHMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesGripBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHMStems(on root: SCNNode) {
        if root.childNode(withName: "htIHMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesGripBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesGripBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHMBees(on root: SCNNode) {
        if root.childNode(withName: "htIHMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesGripBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHMDew(on root: SCNNode) {
        if root.childNode(withName: "htIHMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesGripBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesGripBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesGripBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHMStone(on root: SCNNode) {
        if root.childNode(withName: "htIHMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesGripBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBreechesGripBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBreechesGripBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHMBase(on root: SCNNode) {
        if root.childNode(withName: "htIHMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBreechesGripBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBreechesGripBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesGripBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
