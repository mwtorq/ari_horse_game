import SceneKit
import UIKit

/// Soft HT SoftMassageMittMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMassageMittMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBVBlooms(on: root)
        addBBVStems(on: root)
        addBBVLeaves(on: root)
        addBBVBees(on: root)
        addBBVDew(on: root)
        addBBVGrass(on: root)
        addBBVButterfly(on: root)
        addBBVStone(on: root)
        addBBVSoil(on: root)
        addBBVCloth(on: root)
        addBBVBase(on: root)
        addBBVShadow(on: root)
        polishSoftMassageMittMossCrestMaterials(on: root)
    }

    private static func addBBVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMassageMittMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBVStems(on root: SCNNode) {
        if root.childNode(withName: "htBBVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMassageMittMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMassageMittMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBVBees(on root: SCNNode) {
        if root.childNode(withName: "htBBVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMassageMittMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBVDew(on root: SCNNode) {
        if root.childNode(withName: "htBBVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMassageMittMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMassageMittMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMassageMittMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBVStone(on root: SCNNode) {
        if root.childNode(withName: "htBBVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMassageMittMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMassageMittMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMassageMittMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBVBase(on root: SCNNode) {
        if root.childNode(withName: "htBBVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMassageMittMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMassageMittMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMassageMittMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
