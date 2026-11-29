import SceneKit
import UIKit

/// Soft HT SoftCrossTiePickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTiePickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDIBlooms(on: root)
        addHDIStems(on: root)
        addHDILeaves(on: root)
        addHDIBees(on: root)
        addHDIDew(on: root)
        addHDIGrass(on: root)
        addHDIButterfly(on: root)
        addHDIStone(on: root)
        addHDISoil(on: root)
        addHDICloth(on: root)
        addHDIBase(on: root)
        addHDIShadow(on: root)
        polishSoftCrossTiePickMossCrestMaterials(on: root)
    }

    private static func addHDIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTiePickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDIStems(on root: SCNNode) {
        if root.childNode(withName: "htHDIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTiePickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTiePickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDIBees(on root: SCNNode) {
        if root.childNode(withName: "htHDIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTiePickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDIDew(on root: SCNNode) {
        if root.childNode(withName: "htHDIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTiePickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTiePickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTiePickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDIStone(on root: SCNNode) {
        if root.childNode(withName: "htHDIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTiePickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDISoil(on root: SCNNode) {
        if root.childNode(withName: "htHDISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrossTiePickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDICloth(on root: SCNNode) {
        if root.childNode(withName: "htHDICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrossTiePickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDIBase(on root: SCNNode) {
        if root.childNode(withName: "htHDIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrossTiePickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrossTiePickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTiePickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
