import SceneKit
import UIKit

/// Soft HT LadybugTrail accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesLadybugTrailLook3D {

    static func applyAll(on root: SCNNode) {
        addLbtBlooms(on: root)
        addLbtStems(on: root)
        addLbtLeaves(on: root)
        addLbtBees(on: root)
        addLbtDew(on: root)
        addLbtGrass(on: root)
        addLbtButterfly(on: root)
        addLbtStone(on: root)
        addLbtSoil(on: root)
        addLbtCloth(on: root)
        addLbtBase(on: root)
        addLbtShadow(on: root)
        polishLadybugTrailMaterials(on: root)
    }

    private static func addLbtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLbtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbtBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.ladybugTrailBloom(index: i)
            b.position = SCNVector3(p.x + -0.55 + Float(i % 4) * 0.12, 0.05, p.z + 0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbtStems(on root: SCNNode) {
        if root.childNode(withName: "htLbtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbtStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.ladybugTrailStem(index: i)
            st.position = SCNVector3(p.x + -0.55 + Float(i % 4) * 0.12, 0.02, p.z + 0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLbtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbtLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.ladybugTrailLeaf(index: i)
            l.position = SCNVector3(p.x + -0.6000000000000001 + Float(i) * 0.12, 0.08, p.z + 0.3)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLbtBees(on root: SCNNode) {
        if root.childNode(withName: "htLbtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbtBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.ladybugTrailBee(index: i)
            b.position = SCNVector3(p.x + -0.45000000000000007 + Float(i) * 0.12, 0.12, p.z + 0.44999999999999996)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbtDew(on root: SCNNode) {
        if root.childNode(withName: "htLbtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbtDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.ladybugTrailDew(index: i)
            d.position = SCNVector3(p.x + -0.5 + Float(i) * 0.08, 0.03, p.z + 0.39999999999999997)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLbtGrass(on root: SCNNode) {
        if root.childNode(withName: "htLbtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbtGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.ladybugTrailGrass(index: i)
            g.position = SCNVector3(p.x + -0.65 + Float(i) * 0.1, 0.07, p.z + 0.24999999999999997)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLbtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLbtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbtButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.ladybugTrailButterfly(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.2, 0.18, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbtStone(on root: SCNNode) {
        if root.childNode(withName: "htLbtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbtStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.ladybugTrailStone(index: i)
            st.position = SCNVector3(p.x + -0.7000000000000001 + Float(i) * 0.18, 0.05, p.z + 0.5)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbtSoil(on root: SCNNode) {
        if root.childNode(withName: "htLbtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbtSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.ladybugTrailSoil()
        so.position = SCNVector3(p.x + -0.4, 0.03, p.z + 0.39999999999999997)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addLbtCloth(on root: SCNNode) {
        if root.childNode(withName: "htLbtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbtCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.ladybugTrailCloth()
        c.position = SCNVector3(p.x + -0.4, 0.04, p.z + 0.39999999999999997)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addLbtBase(on root: SCNNode) {
        if root.childNode(withName: "htLbtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbtBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.ladybugTrailBase()
        b.position = SCNVector3(p.x + -0.4, 0.01, p.z + 0.39999999999999997)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addLbtShadow(on root: SCNNode) {
        if root.childNode(withName: "htLbtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbtShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.ladybugTrailShadow()
        sh.position = SCNVector3(p.x + -0.4, 0.005, p.z + 0.39999999999999997)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishLadybugTrailMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
