import SceneKit
import UIKit

/// Soft HT SoftGreenLentilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGreenLentilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACDBlooms(on: root)
        addACDStems(on: root)
        addACDLeaves(on: root)
        addACDBees(on: root)
        addACDDew(on: root)
        addACDGrass(on: root)
        addACDButterfly(on: root)
        addACDStone(on: root)
        addACDSoil(on: root)
        addACDCloth(on: root)
        addACDBase(on: root)
        addACDShadow(on: root)
        polishSoftGreenLentilMossCrestMaterials(on: root)
    }

    private static func addACDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softGreenLentilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACDStems(on root: SCNNode) {
        if root.childNode(withName: "htACDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softGreenLentilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softGreenLentilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACDBees(on root: SCNNode) {
        if root.childNode(withName: "htACDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softGreenLentilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACDDew(on root: SCNNode) {
        if root.childNode(withName: "htACDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softGreenLentilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACDGrass(on root: SCNNode) {
        if root.childNode(withName: "htACDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softGreenLentilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softGreenLentilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACDStone(on root: SCNNode) {
        if root.childNode(withName: "htACDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softGreenLentilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACDSoil(on root: SCNNode) {
        if root.childNode(withName: "htACDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGreenLentilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACDCloth(on root: SCNNode) {
        if root.childNode(withName: "htACDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGreenLentilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACDBase(on root: SCNNode) {
        if root.childNode(withName: "htACDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGreenLentilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACDShadow(on root: SCNNode) {
        if root.childNode(withName: "htACDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGreenLentilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGreenLentilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
