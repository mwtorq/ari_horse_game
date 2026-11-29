import SceneKit
import UIKit

/// Soft HT SoftTurban accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurbanLook3D {

    static func applyAll(on root: SCNNode) {{

        addTrbBlooms(on: root)
        addTrbStems(on: root)
        addTrbLeaves(on: root)
        addTrbBees(on: root)
        addTrbDew(on: root)
        addTrbGrass(on: root)
        addTrbButterfly(on: root)
        addTrbStone(on: root)
        addTrbSoil(on: root)
        addTrbCloth(on: root)
        addTrbBase(on: root)
        addTrbShadow(on: root)
        polishSoftTurbanMaterials(on: root)
    }

    private static func addTrbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTrbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurbanBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrbStems(on root: SCNNode) {
        if root.childNode(withName: "htTrbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurbanStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTrbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurbanLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTrbBees(on root: SCNNode) {
        if root.childNode(withName: "htTrbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurbanBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrbDew(on root: SCNNode) {
        if root.childNode(withName: "htTrbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurbanDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTrbGrass(on root: SCNNode) {
        if root.childNode(withName: "htTrbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurbanGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTrbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTrbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurbanButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrbStone(on root: SCNNode) {
        if root.childNode(withName: "htTrbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurbanStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrbSoil(on root: SCNNode) {
        if root.childNode(withName: "htTrbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurbanSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrbCloth(on root: SCNNode) {
        if root.childNode(withName: "htTrbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurbanCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrbBase(on root: SCNNode) {
        if root.childNode(withName: "htTrbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurbanBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrbShadow(on root: SCNNode) {
        if root.childNode(withName: "htTrbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurbanShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurbanMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
