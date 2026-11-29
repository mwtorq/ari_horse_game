import SceneKit
import UIKit

/// Soft HT SoftLipFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLVBlooms(on: root)
        addKLVStems(on: root)
        addKLVLeaves(on: root)
        addKLVBees(on: root)
        addKLVDew(on: root)
        addKLVGrass(on: root)
        addKLVButterfly(on: root)
        addKLVStone(on: root)
        addKLVSoil(on: root)
        addKLVCloth(on: root)
        addKLVBase(on: root)
        addKLVShadow(on: root)
        polishSoftLipFrameBarnMossCrestMaterials(on: root)
    }

    private static func addKLVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLVStems(on root: SCNNode) {
        if root.childNode(withName: "htKLVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLVBees(on root: SCNNode) {
        if root.childNode(withName: "htKLVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLVDew(on root: SCNNode) {
        if root.childNode(withName: "htKLVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLVGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLVStone(on root: SCNNode) {
        if root.childNode(withName: "htKLVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLVSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLipFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLVCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLipFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLVBase(on root: SCNNode) {
        if root.childNode(withName: "htKLVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLipFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLVShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLipFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
