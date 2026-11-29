import SceneKit
import UIKit

/// Soft HT FrogLilyLog accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFrogLilyLogLook3D {

    static func applyAll(on root: SCNNode) {
        addFrgBlooms(on: root)
        addFrgStems(on: root)
        addFrgLeaves(on: root)
        addFrgBees(on: root)
        addFrgDew(on: root)
        addFrgGrass(on: root)
        addFrgButterfly(on: root)
        addFrgStone(on: root)
        addFrgSoil(on: root)
        addFrgCloth(on: root)
        addFrgBase(on: root)
        addFrgShadow(on: root)
        polishFrogLilyLogMaterials(on: root)
    }

    private static func addFrgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFrgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrgBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.frogLilyLogBloom(index: i)
            b.position = SCNVector3(p.x + -0.75 + Float(i % 4) * 0.12, 0.1, p.z + 0.3 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFrgStems(on root: SCNNode) {
        if root.childNode(withName: "htFrgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrgStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.frogLilyLogStem(index: i)
            st.position = SCNVector3(p.x + -0.75 + Float(i % 4) * 0.12, 0.05, p.z + 0.3 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFrgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFrgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrgLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.frogLilyLogLeaf(index: i)
            l.position = SCNVector3(p.x + -0.8 + Float(i) * 0.12, 0.13, p.z + 0.25)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFrgBees(on root: SCNNode) {
        if root.childNode(withName: "htFrgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrgBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.frogLilyLogBee(index: i)
            b.position = SCNVector3(p.x + -0.65 + Float(i) * 0.12, 0.2, p.z + 0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFrgDew(on root: SCNNode) {
        if root.childNode(withName: "htFrgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrgDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.frogLilyLogDew(index: i)
            d.position = SCNVector3(p.x + -0.7 + Float(i) * 0.08, 0.08, p.z + 0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFrgGrass(on root: SCNNode) {
        if root.childNode(withName: "htFrgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrgGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.frogLilyLogGrass(index: i)
            g.position = SCNVector3(p.x + -0.85 + Float(i) * 0.1, 0.12000000000000001, p.z + 0.19999999999999998)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFrgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFrgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrgButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.frogLilyLogButterfly(index: i)
            b.position = SCNVector3(p.x + -0.6 + Float(i) * 0.2, 0.26, p.z + 0.44999999999999996)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFrgStone(on root: SCNNode) {
        if root.childNode(withName: "htFrgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrgStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.frogLilyLogStone(index: i)
            st.position = SCNVector3(p.x + -0.9 + Float(i) * 0.18, 0.05, p.z + 0.44999999999999996)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFrgSoil(on root: SCNNode) {
        if root.childNode(withName: "htFrgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrgSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.frogLilyLogSoil()
        so.position = SCNVector3(p.x + -0.6, 0.03, p.z + 0.35)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addFrgCloth(on root: SCNNode) {
        if root.childNode(withName: "htFrgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrgCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.frogLilyLogCloth()
        c.position = SCNVector3(p.x + -0.6, 0.04, p.z + 0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addFrgBase(on root: SCNNode) {
        if root.childNode(withName: "htFrgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrgBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.frogLilyLogBase()
        b.position = SCNVector3(p.x + -0.6, 0.01, p.z + 0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addFrgShadow(on root: SCNNode) {
        if root.childNode(withName: "htFrgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrgShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.frogLilyLogShadow()
        sh.position = SCNVector3(p.x + -0.6, 0.005, p.z + 0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishFrogLilyLogMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
