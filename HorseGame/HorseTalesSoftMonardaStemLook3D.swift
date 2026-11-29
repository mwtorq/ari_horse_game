import SceneKit
import UIKit

/// Soft HT SoftMonardaStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMonardaStemLook3D {

    static func applyAll(on root: SCNNode) {
        addMdsBlooms(on: root)
        addMdsStems(on: root)
        addMdsLeaves(on: root)
        addMdsBees(on: root)
        addMdsDew(on: root)
        addMdsGrass(on: root)
        addMdsButterfly(on: root)
        addMdsStone(on: root)
        addMdsSoil(on: root)
        addMdsCloth(on: root)
        addMdsBase(on: root)
        addMdsShadow(on: root)
        polishSoftMonardaStemMaterials(on: root)
    }

    private static func addMdsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMdsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMonardaStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMdsStems(on root: SCNNode) {
        if root.childNode(withName: "htMdsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMonardaStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMdsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMdsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMonardaStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMdsBees(on root: SCNNode) {
        if root.childNode(withName: "htMdsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMonardaStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.70)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMdsDew(on root: SCNNode) {
        if root.childNode(withName: "htMdsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMonardaStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMdsGrass(on root: SCNNode) {
        if root.childNode(withName: "htMdsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMonardaStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.50)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMdsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMdsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMonardaStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMdsStone(on root: SCNNode) {
        if root.childNode(withName: "htMdsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMonardaStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMdsSoil(on root: SCNNode) {
        if root.childNode(withName: "htMdsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMonardaStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMdsCloth(on root: SCNNode) {
        if root.childNode(withName: "htMdsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMonardaStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMdsBase(on root: SCNNode) {
        if root.childNode(withName: "htMdsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMonardaStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMdsShadow(on root: SCNNode) {
        if root.childNode(withName: "htMdsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMonardaStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMonardaStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
