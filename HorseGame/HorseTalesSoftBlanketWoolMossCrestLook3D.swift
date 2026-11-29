import SceneKit
import UIKit

/// Soft HT SoftBlanketWoolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketWoolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQMBlooms(on: root)
        addHQMStems(on: root)
        addHQMLeaves(on: root)
        addHQMBees(on: root)
        addHQMDew(on: root)
        addHQMGrass(on: root)
        addHQMButterfly(on: root)
        addHQMStone(on: root)
        addHQMSoil(on: root)
        addHQMCloth(on: root)
        addHQMBase(on: root)
        addHQMShadow(on: root)
        polishSoftBlanketWoolMossCrestMaterials(on: root)
    }

    private static func addHQMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketWoolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQMStems(on root: SCNNode) {
        if root.childNode(withName: "htHQMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketWoolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketWoolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQMBees(on root: SCNNode) {
        if root.childNode(withName: "htHQMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketWoolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQMDew(on root: SCNNode) {
        if root.childNode(withName: "htHQMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketWoolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketWoolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketWoolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQMStone(on root: SCNNode) {
        if root.childNode(withName: "htHQMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketWoolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBlanketWoolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBlanketWoolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQMBase(on root: SCNNode) {
        if root.childNode(withName: "htHQMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBlanketWoolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBlanketWoolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketWoolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
