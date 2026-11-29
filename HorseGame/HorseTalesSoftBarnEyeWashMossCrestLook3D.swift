import SceneKit
import UIKit

/// Soft HT SoftBarnEyeWashMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnEyeWashMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPPBlooms(on: root)
        addGPPStems(on: root)
        addGPPLeaves(on: root)
        addGPPBees(on: root)
        addGPPDew(on: root)
        addGPPGrass(on: root)
        addGPPButterfly(on: root)
        addGPPStone(on: root)
        addGPPSoil(on: root)
        addGPPCloth(on: root)
        addGPPBase(on: root)
        addGPPShadow(on: root)
        polishSoftBarnEyeWashMossCrestMaterials(on: root)
    }

    private static func addGPPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnEyeWashMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPPStems(on root: SCNNode) {
        if root.childNode(withName: "htGPPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnEyeWashMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnEyeWashMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPPBees(on root: SCNNode) {
        if root.childNode(withName: "htGPPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnEyeWashMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPPDew(on root: SCNNode) {
        if root.childNode(withName: "htGPPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnEyeWashMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnEyeWashMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnEyeWashMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPPStone(on root: SCNNode) {
        if root.childNode(withName: "htGPPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnEyeWashMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnEyeWashMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnEyeWashMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPPBase(on root: SCNNode) {
        if root.childNode(withName: "htGPPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnEyeWashMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnEyeWashMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnEyeWashMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
