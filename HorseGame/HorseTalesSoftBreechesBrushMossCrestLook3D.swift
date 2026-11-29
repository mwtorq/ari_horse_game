import SceneKit
import UIKit

/// Soft HT SoftBreechesBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHVBlooms(on: root)
        addIHVStems(on: root)
        addIHVLeaves(on: root)
        addIHVBees(on: root)
        addIHVDew(on: root)
        addIHVGrass(on: root)
        addIHVButterfly(on: root)
        addIHVStone(on: root)
        addIHVSoil(on: root)
        addIHVCloth(on: root)
        addIHVBase(on: root)
        addIHVShadow(on: root)
        polishSoftBreechesBrushMossCrestMaterials(on: root)
    }

    private static func addIHVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHVStems(on root: SCNNode) {
        if root.childNode(withName: "htIHVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHVBees(on root: SCNNode) {
        if root.childNode(withName: "htIHVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHVDew(on root: SCNNode) {
        if root.childNode(withName: "htIHVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHVStone(on root: SCNNode) {
        if root.childNode(withName: "htIHVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBreechesBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBreechesBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHVBase(on root: SCNNode) {
        if root.childNode(withName: "htIHVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBreechesBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBreechesBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
