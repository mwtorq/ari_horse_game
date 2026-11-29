import SceneKit
import UIKit

/// Soft HT SoftMustardRootCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMustardRootCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMsrBlooms(on: root)
        addMsrStems(on: root)
        addMsrLeaves(on: root)
        addMsrBees(on: root)
        addMsrDew(on: root)
        addMsrGrass(on: root)
        addMsrButterfly(on: root)
        addMsrStone(on: root)
        addMsrSoil(on: root)
        addMsrCloth(on: root)
        addMsrBase(on: root)
        addMsrShadow(on: root)
        polishSoftMustardRootCrestMaterials(on: root)
    }

    private static func addMsrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMsrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsrBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMustardRootCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsrStems(on root: SCNNode) {
        if root.childNode(withName: "htMsrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsrStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMustardRootCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMsrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMsrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsrLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMustardRootCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMsrBees(on root: SCNNode) {
        if root.childNode(withName: "htMsrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsrBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMustardRootCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsrDew(on root: SCNNode) {
        if root.childNode(withName: "htMsrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsrDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMustardRootCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMsrGrass(on root: SCNNode) {
        if root.childNode(withName: "htMsrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsrGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMustardRootCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMsrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMsrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsrButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMustardRootCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsrStone(on root: SCNNode) {
        if root.childNode(withName: "htMsrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsrStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMustardRootCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMsrSoil(on root: SCNNode) {
        if root.childNode(withName: "htMsrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsrSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMustardRootCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsrCloth(on root: SCNNode) {
        if root.childNode(withName: "htMsrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsrCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMustardRootCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsrBase(on root: SCNNode) {
        if root.childNode(withName: "htMsrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsrBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMustardRootCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsrShadow(on root: SCNNode) {
        if root.childNode(withName: "htMsrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsrShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMustardRootCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMustardRootCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
