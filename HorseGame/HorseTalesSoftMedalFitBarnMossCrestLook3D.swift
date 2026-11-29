import SceneKit
import UIKit

/// Soft HT SoftMedalFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQOBlooms(on: root)
        addIQOStems(on: root)
        addIQOLeaves(on: root)
        addIQOBees(on: root)
        addIQODew(on: root)
        addIQOGrass(on: root)
        addIQOButterfly(on: root)
        addIQOStone(on: root)
        addIQOSoil(on: root)
        addIQOCloth(on: root)
        addIQOBase(on: root)
        addIQOShadow(on: root)
        polishSoftMedalFitBarnMossCrestMaterials(on: root)
    }

    private static func addIQOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQOStems(on root: SCNNode) {
        if root.childNode(withName: "htIQOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQOBees(on root: SCNNode) {
        if root.childNode(withName: "htIQOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQODew(on root: SCNNode) {
        if root.childNode(withName: "htIQODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQOGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQOStone(on root: SCNNode) {
        if root.childNode(withName: "htIQOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQOSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMedalFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQOCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMedalFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQOBase(on root: SCNNode) {
        if root.childNode(withName: "htIQOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMedalFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQOShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMedalFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
