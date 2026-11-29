import SceneKit
import UIKit

/// Soft HT SoftMagneticClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMagneticClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUYBlooms(on: root)
        addCUYStems(on: root)
        addCUYLeaves(on: root)
        addCUYBees(on: root)
        addCUYDew(on: root)
        addCUYGrass(on: root)
        addCUYButterfly(on: root)
        addCUYStone(on: root)
        addCUYSoil(on: root)
        addCUYCloth(on: root)
        addCUYBase(on: root)
        addCUYShadow(on: root)
        polishSoftMagneticClampMossCrestMaterials(on: root)
    }

    private static func addCUYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMagneticClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUYStems(on root: SCNNode) {
        if root.childNode(withName: "htCUYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMagneticClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMagneticClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUYBees(on root: SCNNode) {
        if root.childNode(withName: "htCUYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMagneticClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUYDew(on root: SCNNode) {
        if root.childNode(withName: "htCUYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMagneticClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMagneticClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMagneticClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUYStone(on root: SCNNode) {
        if root.childNode(withName: "htCUYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMagneticClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMagneticClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMagneticClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUYBase(on root: SCNNode) {
        if root.childNode(withName: "htCUYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMagneticClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMagneticClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMagneticClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
