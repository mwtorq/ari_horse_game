import SceneKit
import UIKit

/// Soft HT SoftBitFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZVBlooms(on: root)
        addHZVStems(on: root)
        addHZVLeaves(on: root)
        addHZVBees(on: root)
        addHZVDew(on: root)
        addHZVGrass(on: root)
        addHZVButterfly(on: root)
        addHZVStone(on: root)
        addHZVSoil(on: root)
        addHZVCloth(on: root)
        addHZVBase(on: root)
        addHZVShadow(on: root)
        polishSoftBitFitBarnMossCrestMaterials(on: root)
    }

    private static func addHZVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZVStems(on root: SCNNode) {
        if root.childNode(withName: "htHZVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZVBees(on root: SCNNode) {
        if root.childNode(withName: "htHZVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZVDew(on root: SCNNode) {
        if root.childNode(withName: "htHZVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZVStone(on root: SCNNode) {
        if root.childNode(withName: "htHZVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBitFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBitFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZVBase(on root: SCNNode) {
        if root.childNode(withName: "htHZVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBitFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBitFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
