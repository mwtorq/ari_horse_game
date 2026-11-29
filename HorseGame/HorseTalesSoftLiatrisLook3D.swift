import SceneKit
import UIKit

/// Soft HT SoftLiatris accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLiatrisLook3D {

    static func applyAll(on root: SCNNode) {
        addLiaBlooms(on: root)
        addLiaStems(on: root)
        addLiaLeaves(on: root)
        addLiaBees(on: root)
        addLiaDew(on: root)
        addLiaGrass(on: root)
        addLiaButterfly(on: root)
        addLiaStone(on: root)
        addLiaSoil(on: root)
        addLiaCloth(on: root)
        addLiaBase(on: root)
        addLiaShadow(on: root)
        polishSoftLiatrisMaterials(on: root)
    }

    private static func addLiaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLiaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiaBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLiatrisBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLiaStems(on root: SCNNode) {
        if root.childNode(withName: "htLiaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiaStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLiatrisStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLiaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLiaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiaLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLiatrisLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLiaBees(on root: SCNNode) {
        if root.childNode(withName: "htLiaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiaBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLiatrisBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLiaDew(on root: SCNNode) {
        if root.childNode(withName: "htLiaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiaDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLiatrisDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLiaGrass(on root: SCNNode) {
        if root.childNode(withName: "htLiaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiaGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLiatrisGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLiaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLiaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiaButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLiatrisButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLiaStone(on root: SCNNode) {
        if root.childNode(withName: "htLiaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiaStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLiatrisStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLiaSoil(on root: SCNNode) {
        if root.childNode(withName: "htLiaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiaSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLiatrisSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLiaCloth(on root: SCNNode) {
        if root.childNode(withName: "htLiaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiaCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLiatrisCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLiaBase(on root: SCNNode) {
        if root.childNode(withName: "htLiaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiaBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLiatrisBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLiaShadow(on root: SCNNode) {
        if root.childNode(withName: "htLiaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiaShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLiatrisShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLiatrisMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
