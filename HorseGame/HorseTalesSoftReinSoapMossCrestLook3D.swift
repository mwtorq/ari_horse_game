import SceneKit
import UIKit

/// Soft HT SoftReinSoapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinSoapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUOBlooms(on: root)
        addHUOStems(on: root)
        addHUOLeaves(on: root)
        addHUOBees(on: root)
        addHUODew(on: root)
        addHUOGrass(on: root)
        addHUOButterfly(on: root)
        addHUOStone(on: root)
        addHUOSoil(on: root)
        addHUOCloth(on: root)
        addHUOBase(on: root)
        addHUOShadow(on: root)
        polishSoftReinSoapMossCrestMaterials(on: root)
    }

    private static func addHUOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinSoapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUOStems(on root: SCNNode) {
        if root.childNode(withName: "htHUOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinSoapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinSoapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUOBees(on root: SCNNode) {
        if root.childNode(withName: "htHUOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinSoapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUODew(on root: SCNNode) {
        if root.childNode(withName: "htHUODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinSoapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinSoapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinSoapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUOStone(on root: SCNNode) {
        if root.childNode(withName: "htHUOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinSoapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHUOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReinSoapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHUOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReinSoapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUOBase(on root: SCNNode) {
        if root.childNode(withName: "htHUOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReinSoapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReinSoapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinSoapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
