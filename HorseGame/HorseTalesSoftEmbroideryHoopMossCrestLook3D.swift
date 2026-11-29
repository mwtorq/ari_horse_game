import SceneKit
import UIKit

/// Soft HT SoftEmbroideryHoopMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmbroideryHoopMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMniBlooms(on: root)
        addMniStems(on: root)
        addMniLeaves(on: root)
        addMniBees(on: root)
        addMniDew(on: root)
        addMniGrass(on: root)
        addMniButterfly(on: root)
        addMniStone(on: root)
        addMniSoil(on: root)
        addMniCloth(on: root)
        addMniBase(on: root)
        addMniShadow(on: root)
        polishSoftEmbroideryHoopMossCrestMaterials(on: root)
    }

    private static func addMniBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMniBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMniBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmbroideryHoopMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMniStems(on root: SCNNode) {
        if root.childNode(withName: "htMniStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMniStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmbroideryHoopMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMniLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMniLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMniLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmbroideryHoopMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMniBees(on root: SCNNode) {
        if root.childNode(withName: "htMniBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMniBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmbroideryHoopMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMniDew(on root: SCNNode) {
        if root.childNode(withName: "htMniDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMniDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmbroideryHoopMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMniGrass(on root: SCNNode) {
        if root.childNode(withName: "htMniGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMniGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmbroideryHoopMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMniButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMniButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMniButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmbroideryHoopMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMniStone(on root: SCNNode) {
        if root.childNode(withName: "htMniStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMniStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmbroideryHoopMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMniSoil(on root: SCNNode) {
        if root.childNode(withName: "htMniSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMniSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEmbroideryHoopMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMniCloth(on root: SCNNode) {
        if root.childNode(withName: "htMniCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMniCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEmbroideryHoopMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMniBase(on root: SCNNode) {
        if root.childNode(withName: "htMniBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMniBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEmbroideryHoopMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMniShadow(on root: SCNNode) {
        if root.childNode(withName: "htMniShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMniShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEmbroideryHoopMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmbroideryHoopMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
