import SceneKit
import UIKit

/// Soft HT SoftJacketGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJVBlooms(on: root)
        addIJVStems(on: root)
        addIJVLeaves(on: root)
        addIJVBees(on: root)
        addIJVDew(on: root)
        addIJVGrass(on: root)
        addIJVButterfly(on: root)
        addIJVStone(on: root)
        addIJVSoil(on: root)
        addIJVCloth(on: root)
        addIJVBase(on: root)
        addIJVShadow(on: root)
        polishSoftJacketGreenBarnMossCrestMaterials(on: root)
    }

    private static func addIJVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJVStems(on root: SCNNode) {
        if root.childNode(withName: "htIJVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJVBees(on root: SCNNode) {
        if root.childNode(withName: "htIJVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJVDew(on root: SCNNode) {
        if root.childNode(withName: "htIJVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJVStone(on root: SCNNode) {
        if root.childNode(withName: "htIJVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJacketGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJacketGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJVBase(on root: SCNNode) {
        if root.childNode(withName: "htIJVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJacketGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJacketGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
