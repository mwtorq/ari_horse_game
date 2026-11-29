import SceneKit
import UIKit

/// Soft HT SoftShirtWhiteBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtWhiteBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKYBlooms(on: root)
        addIKYStems(on: root)
        addIKYLeaves(on: root)
        addIKYBees(on: root)
        addIKYDew(on: root)
        addIKYGrass(on: root)
        addIKYButterfly(on: root)
        addIKYStone(on: root)
        addIKYSoil(on: root)
        addIKYCloth(on: root)
        addIKYBase(on: root)
        addIKYShadow(on: root)
        polishSoftShirtWhiteBarnMossCrestMaterials(on: root)
    }

    private static func addIKYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtWhiteBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKYStems(on root: SCNNode) {
        if root.childNode(withName: "htIKYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtWhiteBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtWhiteBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKYBees(on root: SCNNode) {
        if root.childNode(withName: "htIKYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtWhiteBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKYDew(on root: SCNNode) {
        if root.childNode(withName: "htIKYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtWhiteBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKYGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtWhiteBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtWhiteBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKYStone(on root: SCNNode) {
        if root.childNode(withName: "htIKYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtWhiteBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKYSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShirtWhiteBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKYCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShirtWhiteBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKYBase(on root: SCNNode) {
        if root.childNode(withName: "htIKYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShirtWhiteBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKYShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShirtWhiteBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtWhiteBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
