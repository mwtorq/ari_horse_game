import SceneKit
import UIKit

/// Soft HT SoftCropShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIARBlooms(on: root)
        addIARStems(on: root)
        addIARLeaves(on: root)
        addIARBees(on: root)
        addIARDew(on: root)
        addIARGrass(on: root)
        addIARButterfly(on: root)
        addIARStone(on: root)
        addIARSoil(on: root)
        addIARCloth(on: root)
        addIARBase(on: root)
        addIARShadow(on: root)
        polishSoftCropShelfBarnMossCrestMaterials(on: root)
    }

    private static func addIARBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIARBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIARBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIARStems(on root: SCNNode) {
        if root.childNode(withName: "htIARStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIARStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIARLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIARLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIARLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIARBees(on root: SCNNode) {
        if root.childNode(withName: "htIARBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIARBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIARDew(on root: SCNNode) {
        if root.childNode(withName: "htIARDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIARDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIARGrass(on root: SCNNode) {
        if root.childNode(withName: "htIARGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIARGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIARButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIARButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIARButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIARStone(on root: SCNNode) {
        if root.childNode(withName: "htIARStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIARStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIARSoil(on root: SCNNode) {
        if root.childNode(withName: "htIARSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIARSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCropShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIARCloth(on root: SCNNode) {
        if root.childNode(withName: "htIARCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIARCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCropShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIARBase(on root: SCNNode) {
        if root.childNode(withName: "htIARBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIARBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCropShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIARShadow(on root: SCNNode) {
        if root.childNode(withName: "htIARShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIARShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCropShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
