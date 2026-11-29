import SceneKit
import UIKit

/// Soft HT SoftSchistMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSchistMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIouBlooms(on: root)
        addIouStems(on: root)
        addIouLeaves(on: root)
        addIouBees(on: root)
        addIouDew(on: root)
        addIouGrass(on: root)
        addIouButterfly(on: root)
        addIouStone(on: root)
        addIouSoil(on: root)
        addIouCloth(on: root)
        addIouBase(on: root)
        addIouShadow(on: root)
        polishSoftSchistMossCrestMaterials(on: root)
    }

    private static func addIouBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIouBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIouBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSchistMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIouStems(on root: SCNNode) {
        if root.childNode(withName: "htIouStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIouStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSchistMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIouLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIouLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIouLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSchistMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIouBees(on root: SCNNode) {
        if root.childNode(withName: "htIouBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIouBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSchistMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIouDew(on root: SCNNode) {
        if root.childNode(withName: "htIouDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIouDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSchistMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIouGrass(on root: SCNNode) {
        if root.childNode(withName: "htIouGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIouGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSchistMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIouButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIouButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIouButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSchistMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIouStone(on root: SCNNode) {
        if root.childNode(withName: "htIouStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIouStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSchistMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIouSoil(on root: SCNNode) {
        if root.childNode(withName: "htIouSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIouSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSchistMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIouCloth(on root: SCNNode) {
        if root.childNode(withName: "htIouCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIouCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSchistMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIouBase(on root: SCNNode) {
        if root.childNode(withName: "htIouBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIouBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSchistMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIouShadow(on root: SCNNode) {
        if root.childNode(withName: "htIouShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIouShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSchistMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSchistMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
