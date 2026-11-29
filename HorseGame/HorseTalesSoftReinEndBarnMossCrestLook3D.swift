import SceneKit
import UIKit

/// Soft HT SoftReinEndBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinEndBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTXBlooms(on: root)
        addHTXStems(on: root)
        addHTXLeaves(on: root)
        addHTXBees(on: root)
        addHTXDew(on: root)
        addHTXGrass(on: root)
        addHTXButterfly(on: root)
        addHTXStone(on: root)
        addHTXSoil(on: root)
        addHTXCloth(on: root)
        addHTXBase(on: root)
        addHTXShadow(on: root)
        polishSoftReinEndBarnMossCrestMaterials(on: root)
    }

    private static func addHTXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinEndBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTXStems(on root: SCNNode) {
        if root.childNode(withName: "htHTXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinEndBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinEndBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTXBees(on root: SCNNode) {
        if root.childNode(withName: "htHTXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinEndBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTXDew(on root: SCNNode) {
        if root.childNode(withName: "htHTXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinEndBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinEndBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinEndBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTXStone(on root: SCNNode) {
        if root.childNode(withName: "htHTXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinEndBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinEndBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinEndBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTXBase(on root: SCNNode) {
        if root.childNode(withName: "htHTXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinEndBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinEndBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinEndBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
