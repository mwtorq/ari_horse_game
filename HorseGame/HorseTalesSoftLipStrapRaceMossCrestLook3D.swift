import SceneKit
import UIKit

/// Soft HT SoftLipStrapRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipStrapRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLVBlooms(on: root)
        addGLVStems(on: root)
        addGLVLeaves(on: root)
        addGLVBees(on: root)
        addGLVDew(on: root)
        addGLVGrass(on: root)
        addGLVButterfly(on: root)
        addGLVStone(on: root)
        addGLVSoil(on: root)
        addGLVCloth(on: root)
        addGLVBase(on: root)
        addGLVShadow(on: root)
        polishSoftLipStrapRaceMossCrestMaterials(on: root)
    }

    private static func addGLVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipStrapRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLVStems(on root: SCNNode) {
        if root.childNode(withName: "htGLVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipStrapRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipStrapRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLVBees(on root: SCNNode) {
        if root.childNode(withName: "htGLVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipStrapRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLVDew(on root: SCNNode) {
        if root.childNode(withName: "htGLVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipStrapRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipStrapRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipStrapRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLVStone(on root: SCNNode) {
        if root.childNode(withName: "htGLVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipStrapRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLipStrapRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLipStrapRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLVBase(on root: SCNNode) {
        if root.childNode(withName: "htGLVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLipStrapRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLipStrapRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipStrapRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
