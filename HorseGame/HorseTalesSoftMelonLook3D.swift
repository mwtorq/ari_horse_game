import SceneKit
import UIKit

/// Soft HT SoftMelon accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMelonLook3D {

    static func applyAll(on root: SCNNode) {
        addMelBlooms(on: root)
        addMelStems(on: root)
        addMelLeaves(on: root)
        addMelBees(on: root)
        addMelDew(on: root)
        addMelGrass(on: root)
        addMelButterfly(on: root)
        addMelStone(on: root)
        addMelSoil(on: root)
        addMelCloth(on: root)
        addMelBase(on: root)
        addMelShadow(on: root)
        polishSoftMelonMaterials(on: root)
    }

    private static func addMelBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMelBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMelBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMelonBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMelStems(on root: SCNNode) {
        if root.childNode(withName: "htMelStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMelStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMelonStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMelLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMelLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMelLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMelonLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMelBees(on root: SCNNode) {
        if root.childNode(withName: "htMelBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMelBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMelonBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMelDew(on root: SCNNode) {
        if root.childNode(withName: "htMelDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMelDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMelonDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMelGrass(on root: SCNNode) {
        if root.childNode(withName: "htMelGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMelGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMelonGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMelButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMelButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMelButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMelonButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMelStone(on root: SCNNode) {
        if root.childNode(withName: "htMelStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMelStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMelonStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMelSoil(on root: SCNNode) {
        if root.childNode(withName: "htMelSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMelSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMelonSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMelCloth(on root: SCNNode) {
        if root.childNode(withName: "htMelCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMelCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMelonCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMelBase(on root: SCNNode) {
        if root.childNode(withName: "htMelBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMelBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMelonBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMelShadow(on root: SCNNode) {
        if root.childNode(withName: "htMelShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMelShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMelonShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMelonMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
