import SceneKit
import UIKit

/// Soft HT SoftTansy accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTansyLook3D {

    static func applyAll(on root: SCNNode) {
        addTnsBlooms(on: root)
        addTnsStems(on: root)
        addTnsLeaves(on: root)
        addTnsBees(on: root)
        addTnsDew(on: root)
        addTnsGrass(on: root)
        addTnsButterfly(on: root)
        addTnsStone(on: root)
        addTnsSoil(on: root)
        addTnsCloth(on: root)
        addTnsBase(on: root)
        addTnsShadow(on: root)
        polishSoftTansyMaterials(on: root)
    }

    private static func addTnsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTnsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTansyBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTnsStems(on root: SCNNode) {
        if root.childNode(withName: "htTnsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTansyStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTnsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTnsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTansyLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTnsBees(on root: SCNNode) {
        if root.childNode(withName: "htTnsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTansyBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTnsDew(on root: SCNNode) {
        if root.childNode(withName: "htTnsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTansyDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTnsGrass(on root: SCNNode) {
        if root.childNode(withName: "htTnsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTansyGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTnsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTnsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTansyButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTnsStone(on root: SCNNode) {
        if root.childNode(withName: "htTnsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTansyStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTnsSoil(on root: SCNNode) {
        if root.childNode(withName: "htTnsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTansySoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTnsCloth(on root: SCNNode) {
        if root.childNode(withName: "htTnsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTansyCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTnsBase(on root: SCNNode) {
        if root.childNode(withName: "htTnsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTansyBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTnsShadow(on root: SCNNode) {
        if root.childNode(withName: "htTnsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTansyShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTansyMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
