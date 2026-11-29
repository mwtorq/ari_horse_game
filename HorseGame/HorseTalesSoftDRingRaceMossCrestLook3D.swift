import SceneKit
import UIKit

/// Soft HT SoftDRingRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDRingRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLLBlooms(on: root)
        addGLLStems(on: root)
        addGLLLeaves(on: root)
        addGLLBees(on: root)
        addGLLDew(on: root)
        addGLLGrass(on: root)
        addGLLButterfly(on: root)
        addGLLStone(on: root)
        addGLLSoil(on: root)
        addGLLCloth(on: root)
        addGLLBase(on: root)
        addGLLShadow(on: root)
        polishSoftDRingRaceMossCrestMaterials(on: root)
    }

    private static func addGLLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDRingRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLLStems(on root: SCNNode) {
        if root.childNode(withName: "htGLLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDRingRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDRingRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLLBees(on root: SCNNode) {
        if root.childNode(withName: "htGLLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDRingRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLLDew(on root: SCNNode) {
        if root.childNode(withName: "htGLLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDRingRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDRingRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDRingRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLLStone(on root: SCNNode) {
        if root.childNode(withName: "htGLLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDRingRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDRingRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDRingRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLLBase(on root: SCNNode) {
        if root.childNode(withName: "htGLLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDRingRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDRingRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDRingRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
