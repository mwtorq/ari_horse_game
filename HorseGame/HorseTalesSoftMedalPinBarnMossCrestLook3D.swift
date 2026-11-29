import SceneKit
import UIKit

/// Soft HT SoftMedalPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQYBlooms(on: root)
        addIQYStems(on: root)
        addIQYLeaves(on: root)
        addIQYBees(on: root)
        addIQYDew(on: root)
        addIQYGrass(on: root)
        addIQYButterfly(on: root)
        addIQYStone(on: root)
        addIQYSoil(on: root)
        addIQYCloth(on: root)
        addIQYBase(on: root)
        addIQYShadow(on: root)
        polishSoftMedalPinBarnMossCrestMaterials(on: root)
    }

    private static func addIQYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQYStems(on root: SCNNode) {
        if root.childNode(withName: "htIQYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQYBees(on root: SCNNode) {
        if root.childNode(withName: "htIQYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQYDew(on root: SCNNode) {
        if root.childNode(withName: "htIQYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQYGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQYStone(on root: SCNNode) {
        if root.childNode(withName: "htIQYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQYSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMedalPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQYCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMedalPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQYBase(on root: SCNNode) {
        if root.childNode(withName: "htIQYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMedalPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQYShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMedalPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
