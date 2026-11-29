import SceneKit
import UIKit

/// Soft HT SoftShirtCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKXBlooms(on: root)
        addIKXStems(on: root)
        addIKXLeaves(on: root)
        addIKXBees(on: root)
        addIKXDew(on: root)
        addIKXGrass(on: root)
        addIKXButterfly(on: root)
        addIKXStone(on: root)
        addIKXSoil(on: root)
        addIKXCloth(on: root)
        addIKXBase(on: root)
        addIKXShadow(on: root)
        polishSoftShirtCaseBarnMossCrestMaterials(on: root)
    }

    private static func addIKXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKXStems(on root: SCNNode) {
        if root.childNode(withName: "htIKXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKXBees(on root: SCNNode) {
        if root.childNode(withName: "htIKXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKXDew(on root: SCNNode) {
        if root.childNode(withName: "htIKXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKXGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKXStone(on root: SCNNode) {
        if root.childNode(withName: "htIKXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKXSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShirtCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKXCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShirtCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKXBase(on root: SCNNode) {
        if root.childNode(withName: "htIKXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShirtCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKXShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShirtCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
