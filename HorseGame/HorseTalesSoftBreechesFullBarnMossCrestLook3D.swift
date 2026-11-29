import SceneKit
import UIKit

/// Soft HT SoftBreechesFullBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesFullBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHLBlooms(on: root)
        addIHLStems(on: root)
        addIHLLeaves(on: root)
        addIHLBees(on: root)
        addIHLDew(on: root)
        addIHLGrass(on: root)
        addIHLButterfly(on: root)
        addIHLStone(on: root)
        addIHLSoil(on: root)
        addIHLCloth(on: root)
        addIHLBase(on: root)
        addIHLShadow(on: root)
        polishSoftBreechesFullBarnMossCrestMaterials(on: root)
    }

    private static func addIHLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesFullBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHLStems(on root: SCNNode) {
        if root.childNode(withName: "htIHLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesFullBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesFullBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHLBees(on root: SCNNode) {
        if root.childNode(withName: "htIHLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesFullBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHLDew(on root: SCNNode) {
        if root.childNode(withName: "htIHLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesFullBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHLGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesFullBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesFullBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHLStone(on root: SCNNode) {
        if root.childNode(withName: "htIHLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesFullBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHLSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBreechesFullBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHLCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBreechesFullBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHLBase(on root: SCNNode) {
        if root.childNode(withName: "htIHLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBreechesFullBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHLShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBreechesFullBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesFullBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
