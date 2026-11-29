import SceneKit
import UIKit

/// Soft HT SoftBitCurbBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitCurbBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYVBlooms(on: root)
        addHYVStems(on: root)
        addHYVLeaves(on: root)
        addHYVBees(on: root)
        addHYVDew(on: root)
        addHYVGrass(on: root)
        addHYVButterfly(on: root)
        addHYVStone(on: root)
        addHYVSoil(on: root)
        addHYVCloth(on: root)
        addHYVBase(on: root)
        addHYVShadow(on: root)
        polishSoftBitCurbBarnMossCrestMaterials(on: root)
    }

    private static func addHYVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitCurbBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYVStems(on root: SCNNode) {
        if root.childNode(withName: "htHYVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitCurbBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitCurbBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYVBees(on root: SCNNode) {
        if root.childNode(withName: "htHYVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitCurbBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYVDew(on root: SCNNode) {
        if root.childNode(withName: "htHYVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitCurbBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitCurbBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitCurbBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYVStone(on root: SCNNode) {
        if root.childNode(withName: "htHYVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitCurbBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBitCurbBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBitCurbBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYVBase(on root: SCNNode) {
        if root.childNode(withName: "htHYVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBitCurbBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBitCurbBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitCurbBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
