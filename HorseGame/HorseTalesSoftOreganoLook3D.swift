import SceneKit
import UIKit

/// Soft HT SoftOregano accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOreganoLook3D {

    static func applyAll(on root: SCNNode) {
        addOreBlooms(on: root)
        addOreStems(on: root)
        addOreLeaves(on: root)
        addOreBees(on: root)
        addOreDew(on: root)
        addOreGrass(on: root)
        addOreButterfly(on: root)
        addOreStone(on: root)
        addOreSoil(on: root)
        addOreCloth(on: root)
        addOreBase(on: root)
        addOreShadow(on: root)
        polishSoftOreganoMaterials(on: root)
    }

    private static func addOreBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOreBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOreBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOreganoBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOreStems(on root: SCNNode) {
        if root.childNode(withName: "htOreStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOreStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOreganoStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOreLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOreLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOreLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOreganoLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOreBees(on root: SCNNode) {
        if root.childNode(withName: "htOreBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOreBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOreganoBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOreDew(on root: SCNNode) {
        if root.childNode(withName: "htOreDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOreDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOreganoDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOreGrass(on root: SCNNode) {
        if root.childNode(withName: "htOreGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOreGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOreganoGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOreButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOreButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOreButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOreganoButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOreStone(on root: SCNNode) {
        if root.childNode(withName: "htOreStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOreStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOreganoStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOreSoil(on root: SCNNode) {
        if root.childNode(withName: "htOreSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOreSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOreganoSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOreCloth(on root: SCNNode) {
        if root.childNode(withName: "htOreCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOreCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOreganoCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOreBase(on root: SCNNode) {
        if root.childNode(withName: "htOreBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOreBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOreganoBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOreShadow(on root: SCNNode) {
        if root.childNode(withName: "htOreShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOreShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOreganoShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOreganoMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
