import SceneKit
import UIKit

/// Soft HT SoftBitRaceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitRaceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLBBlooms(on: root)
        addGLBStems(on: root)
        addGLBLeaves(on: root)
        addGLBBees(on: root)
        addGLBDew(on: root)
        addGLBGrass(on: root)
        addGLBButterfly(on: root)
        addGLBStone(on: root)
        addGLBSoil(on: root)
        addGLBCloth(on: root)
        addGLBBase(on: root)
        addGLBShadow(on: root)
        polishSoftBitRaceBarnMossCrestMaterials(on: root)
    }

    private static func addGLBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitRaceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLBStems(on root: SCNNode) {
        if root.childNode(withName: "htGLBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitRaceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitRaceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLBBees(on root: SCNNode) {
        if root.childNode(withName: "htGLBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitRaceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLBDew(on root: SCNNode) {
        if root.childNode(withName: "htGLBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitRaceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitRaceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitRaceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLBStone(on root: SCNNode) {
        if root.childNode(withName: "htGLBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitRaceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBitRaceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBitRaceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLBBase(on root: SCNNode) {
        if root.childNode(withName: "htGLBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBitRaceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBitRaceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitRaceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
