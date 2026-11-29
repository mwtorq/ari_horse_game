import SceneKit
import UIKit

/// Soft HT SoftBrickTrowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrickTrowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGLBlooms(on: root)
        addDGLStems(on: root)
        addDGLLeaves(on: root)
        addDGLBees(on: root)
        addDGLDew(on: root)
        addDGLGrass(on: root)
        addDGLButterfly(on: root)
        addDGLStone(on: root)
        addDGLSoil(on: root)
        addDGLCloth(on: root)
        addDGLBase(on: root)
        addDGLShadow(on: root)
        polishSoftBrickTrowelMossCrestMaterials(on: root)
    }

    private static func addDGLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrickTrowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGLStems(on root: SCNNode) {
        if root.childNode(withName: "htDGLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrickTrowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrickTrowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGLBees(on root: SCNNode) {
        if root.childNode(withName: "htDGLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrickTrowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGLDew(on root: SCNNode) {
        if root.childNode(withName: "htDGLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrickTrowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrickTrowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrickTrowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGLStone(on root: SCNNode) {
        if root.childNode(withName: "htDGLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrickTrowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrickTrowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrickTrowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGLBase(on root: SCNNode) {
        if root.childNode(withName: "htDGLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrickTrowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrickTrowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrickTrowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
