import SceneKit
import UIKit

/// Soft HT SoftTiePressMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTiePressMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMABlooms(on: root)
        addIMAStems(on: root)
        addIMALeaves(on: root)
        addIMABees(on: root)
        addIMADew(on: root)
        addIMAGrass(on: root)
        addIMAButterfly(on: root)
        addIMAStone(on: root)
        addIMASoil(on: root)
        addIMACloth(on: root)
        addIMABase(on: root)
        addIMAShadow(on: root)
        polishSoftTiePressMossCrestMaterials(on: root)
    }

    private static func addIMABlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTiePressMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMAStems(on root: SCNNode) {
        if root.childNode(withName: "htIMAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTiePressMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMALeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTiePressMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMABees(on root: SCNNode) {
        if root.childNode(withName: "htIMABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTiePressMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMADew(on root: SCNNode) {
        if root.childNode(withName: "htIMADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTiePressMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMAGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTiePressMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTiePressMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMAStone(on root: SCNNode) {
        if root.childNode(withName: "htIMAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTiePressMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMASoil(on root: SCNNode) {
        if root.childNode(withName: "htIMASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTiePressMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMACloth(on root: SCNNode) {
        if root.childNode(withName: "htIMACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTiePressMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMABase(on root: SCNNode) {
        if root.childNode(withName: "htIMABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTiePressMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMAShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTiePressMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTiePressMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
