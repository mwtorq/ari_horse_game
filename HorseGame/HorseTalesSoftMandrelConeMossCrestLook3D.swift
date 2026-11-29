import SceneKit
import UIKit

/// Soft HT SoftMandrelConeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMandrelConeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDVBlooms(on: root)
        addCDVStems(on: root)
        addCDVLeaves(on: root)
        addCDVBees(on: root)
        addCDVDew(on: root)
        addCDVGrass(on: root)
        addCDVButterfly(on: root)
        addCDVStone(on: root)
        addCDVSoil(on: root)
        addCDVCloth(on: root)
        addCDVBase(on: root)
        addCDVShadow(on: root)
        polishSoftMandrelConeMossCrestMaterials(on: root)
    }

    private static func addCDVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMandrelConeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDVStems(on root: SCNNode) {
        if root.childNode(withName: "htCDVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMandrelConeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMandrelConeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDVBees(on root: SCNNode) {
        if root.childNode(withName: "htCDVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMandrelConeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDVDew(on root: SCNNode) {
        if root.childNode(withName: "htCDVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMandrelConeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMandrelConeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMandrelConeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDVStone(on root: SCNNode) {
        if root.childNode(withName: "htCDVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMandrelConeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMandrelConeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMandrelConeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDVBase(on root: SCNNode) {
        if root.childNode(withName: "htCDVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMandrelConeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMandrelConeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMandrelConeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
