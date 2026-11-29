import SceneKit
import UIKit

/// Soft HT SoftBootLaceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLaceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFEBlooms(on: root)
        addIFEStems(on: root)
        addIFELeaves(on: root)
        addIFEBees(on: root)
        addIFEDew(on: root)
        addIFEGrass(on: root)
        addIFEButterfly(on: root)
        addIFEStone(on: root)
        addIFESoil(on: root)
        addIFECloth(on: root)
        addIFEBase(on: root)
        addIFEShadow(on: root)
        polishSoftBootLaceBarnMossCrestMaterials(on: root)
    }

    private static func addIFEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLaceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFEStems(on root: SCNNode) {
        if root.childNode(withName: "htIFEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLaceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFELeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLaceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFEBees(on root: SCNNode) {
        if root.childNode(withName: "htIFEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLaceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFEDew(on root: SCNNode) {
        if root.childNode(withName: "htIFEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLaceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFEGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLaceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLaceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFEStone(on root: SCNNode) {
        if root.childNode(withName: "htIFEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLaceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFESoil(on root: SCNNode) {
        if root.childNode(withName: "htIFESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootLaceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFECloth(on root: SCNNode) {
        if root.childNode(withName: "htIFECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootLaceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFEBase(on root: SCNNode) {
        if root.childNode(withName: "htIFEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootLaceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFEShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootLaceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLaceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
