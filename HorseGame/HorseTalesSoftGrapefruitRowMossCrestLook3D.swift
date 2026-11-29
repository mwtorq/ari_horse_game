import SceneKit
import UIKit

/// Soft HT SoftGrapefruitRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrapefruitRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALVBlooms(on: root)
        addALVStems(on: root)
        addALVLeaves(on: root)
        addALVBees(on: root)
        addALVDew(on: root)
        addALVGrass(on: root)
        addALVButterfly(on: root)
        addALVStone(on: root)
        addALVSoil(on: root)
        addALVCloth(on: root)
        addALVBase(on: root)
        addALVShadow(on: root)
        polishSoftGrapefruitRowMossCrestMaterials(on: root)
    }

    private static func addALVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htALVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrapefruitRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALVStems(on root: SCNNode) {
        if root.childNode(withName: "htALVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrapefruitRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htALVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrapefruitRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALVBees(on root: SCNNode) {
        if root.childNode(withName: "htALVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrapefruitRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALVDew(on root: SCNNode) {
        if root.childNode(withName: "htALVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrapefruitRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALVGrass(on root: SCNNode) {
        if root.childNode(withName: "htALVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrapefruitRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrapefruitRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALVStone(on root: SCNNode) {
        if root.childNode(withName: "htALVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrapefruitRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALVSoil(on root: SCNNode) {
        if root.childNode(withName: "htALVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrapefruitRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALVCloth(on root: SCNNode) {
        if root.childNode(withName: "htALVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrapefruitRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALVBase(on root: SCNNode) {
        if root.childNode(withName: "htALVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrapefruitRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALVShadow(on root: SCNNode) {
        if root.childNode(withName: "htALVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrapefruitRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrapefruitRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
