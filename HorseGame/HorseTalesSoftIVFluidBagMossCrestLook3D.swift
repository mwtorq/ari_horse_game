import SceneKit
import UIKit

/// Soft HT SoftIVFluidBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIVFluidBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKEBlooms(on: root)
        addCKEStems(on: root)
        addCKELeaves(on: root)
        addCKEBees(on: root)
        addCKEDew(on: root)
        addCKEGrass(on: root)
        addCKEButterfly(on: root)
        addCKEStone(on: root)
        addCKESoil(on: root)
        addCKECloth(on: root)
        addCKEBase(on: root)
        addCKEShadow(on: root)
        polishSoftIVFluidBagMossCrestMaterials(on: root)
    }

    private static func addCKEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softIVFluidBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKEStems(on root: SCNNode) {
        if root.childNode(withName: "htCKEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softIVFluidBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softIVFluidBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKEBees(on root: SCNNode) {
        if root.childNode(withName: "htCKEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softIVFluidBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKEDew(on root: SCNNode) {
        if root.childNode(withName: "htCKEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softIVFluidBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softIVFluidBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softIVFluidBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKEStone(on root: SCNNode) {
        if root.childNode(withName: "htCKEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softIVFluidBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKESoil(on root: SCNNode) {
        if root.childNode(withName: "htCKESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIVFluidBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKECloth(on root: SCNNode) {
        if root.childNode(withName: "htCKECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIVFluidBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKEBase(on root: SCNNode) {
        if root.childNode(withName: "htCKEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIVFluidBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIVFluidBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIVFluidBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
