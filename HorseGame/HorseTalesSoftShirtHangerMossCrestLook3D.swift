import SceneKit
import UIKit

/// Soft HT SoftShirtHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKSBlooms(on: root)
        addIKSStems(on: root)
        addIKSLeaves(on: root)
        addIKSBees(on: root)
        addIKSDew(on: root)
        addIKSGrass(on: root)
        addIKSButterfly(on: root)
        addIKSStone(on: root)
        addIKSSoil(on: root)
        addIKSCloth(on: root)
        addIKSBase(on: root)
        addIKSShadow(on: root)
        polishSoftShirtHangerMossCrestMaterials(on: root)
    }

    private static func addIKSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKSStems(on root: SCNNode) {
        if root.childNode(withName: "htIKSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKSBees(on root: SCNNode) {
        if root.childNode(withName: "htIKSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKSDew(on root: SCNNode) {
        if root.childNode(withName: "htIKSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKSGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKSStone(on root: SCNNode) {
        if root.childNode(withName: "htIKSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKSSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShirtHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKSCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShirtHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKSBase(on root: SCNNode) {
        if root.childNode(withName: "htIKSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShirtHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKSShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShirtHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
