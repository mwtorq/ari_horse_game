import SceneKit
import UIKit

/// Soft HT SoftShirtShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKOBlooms(on: root)
        addIKOStems(on: root)
        addIKOLeaves(on: root)
        addIKOBees(on: root)
        addIKODew(on: root)
        addIKOGrass(on: root)
        addIKOButterfly(on: root)
        addIKOStone(on: root)
        addIKOSoil(on: root)
        addIKOCloth(on: root)
        addIKOBase(on: root)
        addIKOShadow(on: root)
        polishSoftShirtShelfBarnMossCrestMaterials(on: root)
    }

    private static func addIKOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKOStems(on root: SCNNode) {
        if root.childNode(withName: "htIKOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKOBees(on root: SCNNode) {
        if root.childNode(withName: "htIKOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKODew(on root: SCNNode) {
        if root.childNode(withName: "htIKODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKOGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKOStone(on root: SCNNode) {
        if root.childNode(withName: "htIKOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKOSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShirtShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKOCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShirtShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKOBase(on root: SCNNode) {
        if root.childNode(withName: "htIKOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShirtShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKOShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShirtShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
