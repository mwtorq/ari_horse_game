import SceneKit
import UIKit

/// Soft HT SoftBootRightBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootRightBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFVBlooms(on: root)
        addIFVStems(on: root)
        addIFVLeaves(on: root)
        addIFVBees(on: root)
        addIFVDew(on: root)
        addIFVGrass(on: root)
        addIFVButterfly(on: root)
        addIFVStone(on: root)
        addIFVSoil(on: root)
        addIFVCloth(on: root)
        addIFVBase(on: root)
        addIFVShadow(on: root)
        polishSoftBootRightBarnMossCrestMaterials(on: root)
    }

    private static func addIFVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootRightBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFVStems(on root: SCNNode) {
        if root.childNode(withName: "htIFVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootRightBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootRightBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFVBees(on root: SCNNode) {
        if root.childNode(withName: "htIFVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootRightBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFVDew(on root: SCNNode) {
        if root.childNode(withName: "htIFVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootRightBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootRightBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootRightBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFVStone(on root: SCNNode) {
        if root.childNode(withName: "htIFVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootRightBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootRightBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootRightBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFVBase(on root: SCNNode) {
        if root.childNode(withName: "htIFVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootRightBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootRightBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootRightBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
