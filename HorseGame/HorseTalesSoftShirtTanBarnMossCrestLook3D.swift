import SceneKit
import UIKit

/// Soft HT SoftShirtTanBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtTanBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILBBlooms(on: root)
        addILBStems(on: root)
        addILBLeaves(on: root)
        addILBBees(on: root)
        addILBDew(on: root)
        addILBGrass(on: root)
        addILBButterfly(on: root)
        addILBStone(on: root)
        addILBSoil(on: root)
        addILBCloth(on: root)
        addILBBase(on: root)
        addILBShadow(on: root)
        polishSoftShirtTanBarnMossCrestMaterials(on: root)
    }

    private static func addILBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtTanBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILBStems(on root: SCNNode) {
        if root.childNode(withName: "htILBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtTanBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htILBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtTanBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILBBees(on root: SCNNode) {
        if root.childNode(withName: "htILBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtTanBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILBDew(on root: SCNNode) {
        if root.childNode(withName: "htILBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtTanBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILBGrass(on root: SCNNode) {
        if root.childNode(withName: "htILBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtTanBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtTanBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILBStone(on root: SCNNode) {
        if root.childNode(withName: "htILBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtTanBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILBSoil(on root: SCNNode) {
        if root.childNode(withName: "htILBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShirtTanBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILBCloth(on root: SCNNode) {
        if root.childNode(withName: "htILBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShirtTanBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILBBase(on root: SCNNode) {
        if root.childNode(withName: "htILBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShirtTanBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILBShadow(on root: SCNNode) {
        if root.childNode(withName: "htILBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShirtTanBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtTanBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
