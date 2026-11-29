import SceneKit
import UIKit

/// Soft HT SoftCrossTieMatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieMatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCVBlooms(on: root)
        addHCVStems(on: root)
        addHCVLeaves(on: root)
        addHCVBees(on: root)
        addHCVDew(on: root)
        addHCVGrass(on: root)
        addHCVButterfly(on: root)
        addHCVStone(on: root)
        addHCVSoil(on: root)
        addHCVCloth(on: root)
        addHCVBase(on: root)
        addHCVShadow(on: root)
        polishSoftCrossTieMatMossCrestMaterials(on: root)
    }

    private static func addHCVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieMatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCVStems(on root: SCNNode) {
        if root.childNode(withName: "htHCVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieMatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieMatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCVBees(on root: SCNNode) {
        if root.childNode(withName: "htHCVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieMatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCVDew(on root: SCNNode) {
        if root.childNode(withName: "htHCVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieMatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieMatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieMatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCVStone(on root: SCNNode) {
        if root.childNode(withName: "htHCVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieMatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrossTieMatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrossTieMatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCVBase(on root: SCNNode) {
        if root.childNode(withName: "htHCVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrossTieMatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrossTieMatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieMatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
