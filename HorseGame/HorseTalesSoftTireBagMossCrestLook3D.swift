import SceneKit
import UIKit

/// Soft HT SoftTireBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTireBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERXBlooms(on: root)
        addERXStems(on: root)
        addERXLeaves(on: root)
        addERXBees(on: root)
        addERXDew(on: root)
        addERXGrass(on: root)
        addERXButterfly(on: root)
        addERXStone(on: root)
        addERXSoil(on: root)
        addERXCloth(on: root)
        addERXBase(on: root)
        addERXShadow(on: root)
        polishSoftTireBagMossCrestMaterials(on: root)
    }

    private static func addERXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTireBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERXStems(on root: SCNNode) {
        if root.childNode(withName: "htERXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTireBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htERXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTireBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERXBees(on root: SCNNode) {
        if root.childNode(withName: "htERXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTireBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERXDew(on root: SCNNode) {
        if root.childNode(withName: "htERXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTireBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERXGrass(on root: SCNNode) {
        if root.childNode(withName: "htERXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTireBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTireBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERXStone(on root: SCNNode) {
        if root.childNode(withName: "htERXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTireBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERXSoil(on root: SCNNode) {
        if root.childNode(withName: "htERXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTireBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERXCloth(on root: SCNNode) {
        if root.childNode(withName: "htERXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTireBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERXBase(on root: SCNNode) {
        if root.childNode(withName: "htERXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTireBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERXShadow(on root: SCNNode) {
        if root.childNode(withName: "htERXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTireBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTireBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
