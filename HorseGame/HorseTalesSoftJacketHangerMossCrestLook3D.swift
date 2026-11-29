import SceneKit
import UIKit

/// Soft HT SoftJacketHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJMBlooms(on: root)
        addIJMStems(on: root)
        addIJMLeaves(on: root)
        addIJMBees(on: root)
        addIJMDew(on: root)
        addIJMGrass(on: root)
        addIJMButterfly(on: root)
        addIJMStone(on: root)
        addIJMSoil(on: root)
        addIJMCloth(on: root)
        addIJMBase(on: root)
        addIJMShadow(on: root)
        polishSoftJacketHangerMossCrestMaterials(on: root)
    }

    private static func addIJMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJMStems(on root: SCNNode) {
        if root.childNode(withName: "htIJMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJMBees(on root: SCNNode) {
        if root.childNode(withName: "htIJMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJMDew(on root: SCNNode) {
        if root.childNode(withName: "htIJMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJMStone(on root: SCNNode) {
        if root.childNode(withName: "htIJMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJacketHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJacketHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJMBase(on root: SCNNode) {
        if root.childNode(withName: "htIJMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJacketHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJacketHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
