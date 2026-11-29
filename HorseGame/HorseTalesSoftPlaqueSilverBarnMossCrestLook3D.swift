import SceneKit
import UIKit

/// Soft HT SoftPlaqueSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXLBlooms(on: root)
        addIXLStems(on: root)
        addIXLLeaves(on: root)
        addIXLBees(on: root)
        addIXLDew(on: root)
        addIXLGrass(on: root)
        addIXLButterfly(on: root)
        addIXLStone(on: root)
        addIXLSoil(on: root)
        addIXLCloth(on: root)
        addIXLBase(on: root)
        addIXLShadow(on: root)
        polishSoftPlaqueSilverBarnMossCrestMaterials(on: root)
    }

    private static func addIXLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXLStems(on root: SCNNode) {
        if root.childNode(withName: "htIXLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXLBees(on root: SCNNode) {
        if root.childNode(withName: "htIXLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXLDew(on root: SCNNode) {
        if root.childNode(withName: "htIXLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXLGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXLStone(on root: SCNNode) {
        if root.childNode(withName: "htIXLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXLSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlaqueSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXLCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlaqueSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXLBase(on root: SCNNode) {
        if root.childNode(withName: "htIXLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlaqueSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXLShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlaqueSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
