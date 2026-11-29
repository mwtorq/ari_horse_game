import SceneKit
import UIKit

/// Soft HT SoftCorianderSeed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCorianderSeedLook3D {

    static func applyAll(on root: SCNNode) {
        addScsBlooms(on: root)
        addScsStems(on: root)
        addScsLeaves(on: root)
        addScsBees(on: root)
        addScsDew(on: root)
        addScsGrass(on: root)
        addScsButterfly(on: root)
        addScsStone(on: root)
        addScsSoil(on: root)
        addScsCloth(on: root)
        addScsBase(on: root)
        addScsShadow(on: root)
        polishSoftCorianderSeedMaterials(on: root)
    }

    private static func addScsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htScsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCorianderSeedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScsStems(on root: SCNNode) {
        if root.childNode(withName: "htScsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCorianderSeedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htScsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCorianderSeedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addScsBees(on root: SCNNode) {
        if root.childNode(withName: "htScsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCorianderSeedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScsDew(on root: SCNNode) {
        if root.childNode(withName: "htScsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCorianderSeedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addScsGrass(on root: SCNNode) {
        if root.childNode(withName: "htScsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCorianderSeedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addScsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htScsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCorianderSeedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScsStone(on root: SCNNode) {
        if root.childNode(withName: "htScsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCorianderSeedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScsSoil(on root: SCNNode) {
        if root.childNode(withName: "htScsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCorianderSeedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScsCloth(on root: SCNNode) {
        if root.childNode(withName: "htScsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCorianderSeedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScsBase(on root: SCNNode) {
        if root.childNode(withName: "htScsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCorianderSeedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScsShadow(on root: SCNNode) {
        if root.childNode(withName: "htScsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCorianderSeedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCorianderSeedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
