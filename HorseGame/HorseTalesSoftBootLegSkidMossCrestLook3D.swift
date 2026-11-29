import SceneKit
import UIKit

/// Soft HT SoftBootLegSkidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegSkidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSVBlooms(on: root)
        addHSVStems(on: root)
        addHSVLeaves(on: root)
        addHSVBees(on: root)
        addHSVDew(on: root)
        addHSVGrass(on: root)
        addHSVButterfly(on: root)
        addHSVStone(on: root)
        addHSVSoil(on: root)
        addHSVCloth(on: root)
        addHSVBase(on: root)
        addHSVShadow(on: root)
        polishSoftBootLegSkidMossCrestMaterials(on: root)
    }

    private static func addHSVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegSkidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSVStems(on root: SCNNode) {
        if root.childNode(withName: "htHSVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegSkidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegSkidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSVBees(on root: SCNNode) {
        if root.childNode(withName: "htHSVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegSkidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSVDew(on root: SCNNode) {
        if root.childNode(withName: "htHSVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegSkidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegSkidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegSkidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSVStone(on root: SCNNode) {
        if root.childNode(withName: "htHSVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegSkidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootLegSkidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootLegSkidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSVBase(on root: SCNNode) {
        if root.childNode(withName: "htHSVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootLegSkidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootLegSkidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegSkidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
