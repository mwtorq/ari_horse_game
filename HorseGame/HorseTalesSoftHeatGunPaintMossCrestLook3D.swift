import SceneKit
import UIKit

/// Soft HT SoftHeatGunPaintMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeatGunPaintMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERLBlooms(on: root)
        addERLStems(on: root)
        addERLLeaves(on: root)
        addERLBees(on: root)
        addERLDew(on: root)
        addERLGrass(on: root)
        addERLButterfly(on: root)
        addERLStone(on: root)
        addERLSoil(on: root)
        addERLCloth(on: root)
        addERLBase(on: root)
        addERLShadow(on: root)
        polishSoftHeatGunPaintMossCrestMaterials(on: root)
    }

    private static func addERLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeatGunPaintMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERLStems(on root: SCNNode) {
        if root.childNode(withName: "htERLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeatGunPaintMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htERLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeatGunPaintMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERLBees(on root: SCNNode) {
        if root.childNode(withName: "htERLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeatGunPaintMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERLDew(on root: SCNNode) {
        if root.childNode(withName: "htERLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeatGunPaintMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERLGrass(on root: SCNNode) {
        if root.childNode(withName: "htERLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeatGunPaintMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeatGunPaintMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERLStone(on root: SCNNode) {
        if root.childNode(withName: "htERLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeatGunPaintMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERLSoil(on root: SCNNode) {
        if root.childNode(withName: "htERLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHeatGunPaintMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERLCloth(on root: SCNNode) {
        if root.childNode(withName: "htERLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHeatGunPaintMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERLBase(on root: SCNNode) {
        if root.childNode(withName: "htERLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHeatGunPaintMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERLShadow(on root: SCNNode) {
        if root.childNode(withName: "htERLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHeatGunPaintMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeatGunPaintMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
