import SceneKit
import UIKit

/// Soft HT SoftCropLashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropLashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIACBlooms(on: root)
        addIACStems(on: root)
        addIACLeaves(on: root)
        addIACBees(on: root)
        addIACDew(on: root)
        addIACGrass(on: root)
        addIACButterfly(on: root)
        addIACStone(on: root)
        addIACSoil(on: root)
        addIACCloth(on: root)
        addIACBase(on: root)
        addIACShadow(on: root)
        polishSoftCropLashBarnMossCrestMaterials(on: root)
    }

    private static func addIACBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIACBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIACBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropLashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIACStems(on root: SCNNode) {
        if root.childNode(withName: "htIACStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIACStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropLashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIACLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIACLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIACLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropLashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIACBees(on root: SCNNode) {
        if root.childNode(withName: "htIACBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIACBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropLashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIACDew(on root: SCNNode) {
        if root.childNode(withName: "htIACDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIACDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropLashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIACGrass(on root: SCNNode) {
        if root.childNode(withName: "htIACGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIACGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropLashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIACButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIACButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIACButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropLashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIACStone(on root: SCNNode) {
        if root.childNode(withName: "htIACStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIACStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropLashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIACSoil(on root: SCNNode) {
        if root.childNode(withName: "htIACSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIACSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCropLashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIACCloth(on root: SCNNode) {
        if root.childNode(withName: "htIACCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIACCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCropLashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIACBase(on root: SCNNode) {
        if root.childNode(withName: "htIACBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIACBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCropLashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIACShadow(on root: SCNNode) {
        if root.childNode(withName: "htIACShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIACShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCropLashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropLashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
