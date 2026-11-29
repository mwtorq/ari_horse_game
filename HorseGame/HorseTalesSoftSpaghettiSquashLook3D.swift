import SceneKit
import UIKit

/// Soft HT SoftSpaghettiSquash accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpaghettiSquashLook3D {

    static func applyAll(on root: SCNNode) {{

        addSgsBlooms(on: root)
        addSgsStems(on: root)
        addSgsLeaves(on: root)
        addSgsBees(on: root)
        addSgsDew(on: root)
        addSgsGrass(on: root)
        addSgsButterfly(on: root)
        addSgsStone(on: root)
        addSgsSoil(on: root)
        addSgsCloth(on: root)
        addSgsBase(on: root)
        addSgsShadow(on: root)
        polishSoftSpaghettiSquashMaterials(on: root)
    }

    private static func addSgsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSgsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpaghettiSquashBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgsStems(on root: SCNNode) {
        if root.childNode(withName: "htSgsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpaghettiSquashStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSgsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSgsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpaghettiSquashLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSgsBees(on root: SCNNode) {
        if root.childNode(withName: "htSgsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpaghettiSquashBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgsDew(on root: SCNNode) {
        if root.childNode(withName: "htSgsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpaghettiSquashDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSgsGrass(on root: SCNNode) {
        if root.childNode(withName: "htSgsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpaghettiSquashGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSgsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSgsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpaghettiSquashButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgsStone(on root: SCNNode) {
        if root.childNode(withName: "htSgsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpaghettiSquashStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSgsSoil(on root: SCNNode) {
        if root.childNode(withName: "htSgsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpaghettiSquashSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgsCloth(on root: SCNNode) {
        if root.childNode(withName: "htSgsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpaghettiSquashCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgsBase(on root: SCNNode) {
        if root.childNode(withName: "htSgsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpaghettiSquashBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgsShadow(on root: SCNNode) {
        if root.childNode(withName: "htSgsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpaghettiSquashShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpaghettiSquashMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
