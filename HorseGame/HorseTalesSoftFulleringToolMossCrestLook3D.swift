import SceneKit
import UIKit

/// Soft HT SoftFulleringToolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFulleringToolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCETBlooms(on: root)
        addCETStems(on: root)
        addCETLeaves(on: root)
        addCETBees(on: root)
        addCETDew(on: root)
        addCETGrass(on: root)
        addCETButterfly(on: root)
        addCETStone(on: root)
        addCETSoil(on: root)
        addCETCloth(on: root)
        addCETBase(on: root)
        addCETShadow(on: root)
        polishSoftFulleringToolMossCrestMaterials(on: root)
    }

    private static func addCETBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCETBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCETBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFulleringToolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCETStems(on root: SCNNode) {
        if root.childNode(withName: "htCETStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCETStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFulleringToolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCETLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCETLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCETLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFulleringToolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCETBees(on root: SCNNode) {
        if root.childNode(withName: "htCETBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCETBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFulleringToolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCETDew(on root: SCNNode) {
        if root.childNode(withName: "htCETDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCETDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFulleringToolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCETGrass(on root: SCNNode) {
        if root.childNode(withName: "htCETGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCETGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFulleringToolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCETButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCETButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCETButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFulleringToolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCETStone(on root: SCNNode) {
        if root.childNode(withName: "htCETStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCETStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFulleringToolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCETSoil(on root: SCNNode) {
        if root.childNode(withName: "htCETSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCETSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFulleringToolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCETCloth(on root: SCNNode) {
        if root.childNode(withName: "htCETCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCETCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFulleringToolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCETBase(on root: SCNNode) {
        if root.childNode(withName: "htCETBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCETBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFulleringToolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCETShadow(on root: SCNNode) {
        if root.childNode(withName: "htCETShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCETShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFulleringToolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFulleringToolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
