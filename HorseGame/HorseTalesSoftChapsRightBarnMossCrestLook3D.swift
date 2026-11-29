import SceneKit
import UIKit

/// Soft HT SoftChapsRightBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsRightBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHEBlooms(on: root)
        addIHEStems(on: root)
        addIHELeaves(on: root)
        addIHEBees(on: root)
        addIHEDew(on: root)
        addIHEGrass(on: root)
        addIHEButterfly(on: root)
        addIHEStone(on: root)
        addIHESoil(on: root)
        addIHECloth(on: root)
        addIHEBase(on: root)
        addIHEShadow(on: root)
        polishSoftChapsRightBarnMossCrestMaterials(on: root)
    }

    private static func addIHEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsRightBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHEStems(on root: SCNNode) {
        if root.childNode(withName: "htIHEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsRightBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHELeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsRightBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHEBees(on root: SCNNode) {
        if root.childNode(withName: "htIHEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsRightBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHEDew(on root: SCNNode) {
        if root.childNode(withName: "htIHEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsRightBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHEGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsRightBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsRightBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHEStone(on root: SCNNode) {
        if root.childNode(withName: "htIHEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsRightBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHESoil(on root: SCNNode) {
        if root.childNode(withName: "htIHESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChapsRightBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHECloth(on root: SCNNode) {
        if root.childNode(withName: "htIHECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChapsRightBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHEBase(on root: SCNNode) {
        if root.childNode(withName: "htIHEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChapsRightBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHEShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChapsRightBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsRightBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
