import SceneKit
import UIKit

/// Soft HT SoftMaize accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMaizeLook3D {

    static func applyAll(on root: SCNNode) {
        addMazBlooms(on: root)
        addMazStems(on: root)
        addMazLeaves(on: root)
        addMazBees(on: root)
        addMazDew(on: root)
        addMazGrass(on: root)
        addMazButterfly(on: root)
        addMazStone(on: root)
        addMazSoil(on: root)
        addMazCloth(on: root)
        addMazBase(on: root)
        addMazShadow(on: root)
        polishSoftMaizeMaterials(on: root)
    }

    private static func addMazBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMazBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMazBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMaizeBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMazStems(on root: SCNNode) {
        if root.childNode(withName: "htMazStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMazStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMaizeStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMazLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMazLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMazLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMaizeLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMazBees(on root: SCNNode) {
        if root.childNode(withName: "htMazBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMazBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMaizeBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMazDew(on root: SCNNode) {
        if root.childNode(withName: "htMazDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMazDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMaizeDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMazGrass(on root: SCNNode) {
        if root.childNode(withName: "htMazGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMazGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMaizeGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMazButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMazButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMazButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMaizeButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMazStone(on root: SCNNode) {
        if root.childNode(withName: "htMazStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMazStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMaizeStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMazSoil(on root: SCNNode) {
        if root.childNode(withName: "htMazSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMazSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMaizeSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMazCloth(on root: SCNNode) {
        if root.childNode(withName: "htMazCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMazCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMaizeCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMazBase(on root: SCNNode) {
        if root.childNode(withName: "htMazBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMazBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMaizeBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMazShadow(on root: SCNNode) {
        if root.childNode(withName: "htMazShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMazShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMaizeShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMaizeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
