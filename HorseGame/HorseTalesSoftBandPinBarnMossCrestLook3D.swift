import SceneKit
import UIKit

/// Soft HT SoftBandPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNDBlooms(on: root)
        addKNDStems(on: root)
        addKNDLeaves(on: root)
        addKNDBees(on: root)
        addKNDDew(on: root)
        addKNDGrass(on: root)
        addKNDButterfly(on: root)
        addKNDStone(on: root)
        addKNDSoil(on: root)
        addKNDCloth(on: root)
        addKNDBase(on: root)
        addKNDShadow(on: root)
        polishSoftBandPinBarnMossCrestMaterials(on: root)
    }

    private static func addKNDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNDStems(on root: SCNNode) {
        if root.childNode(withName: "htKNDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNDBees(on root: SCNNode) {
        if root.childNode(withName: "htKNDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNDDew(on root: SCNNode) {
        if root.childNode(withName: "htKNDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNDGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNDStone(on root: SCNNode) {
        if root.childNode(withName: "htKNDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNDSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBandPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNDCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBandPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNDBase(on root: SCNNode) {
        if root.childNode(withName: "htKNDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBandPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNDShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBandPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
