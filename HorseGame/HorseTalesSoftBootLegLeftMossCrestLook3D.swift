import SceneKit
import UIKit

/// Soft HT SoftBootLegLeftMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegLeftMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTOBlooms(on: root)
        addHTOStems(on: root)
        addHTOLeaves(on: root)
        addHTOBees(on: root)
        addHTODew(on: root)
        addHTOGrass(on: root)
        addHTOButterfly(on: root)
        addHTOStone(on: root)
        addHTOSoil(on: root)
        addHTOCloth(on: root)
        addHTOBase(on: root)
        addHTOShadow(on: root)
        polishSoftBootLegLeftMossCrestMaterials(on: root)
    }

    private static func addHTOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegLeftMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTOStems(on root: SCNNode) {
        if root.childNode(withName: "htHTOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegLeftMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegLeftMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTOBees(on root: SCNNode) {
        if root.childNode(withName: "htHTOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegLeftMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTODew(on root: SCNNode) {
        if root.childNode(withName: "htHTODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegLeftMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegLeftMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegLeftMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTOStone(on root: SCNNode) {
        if root.childNode(withName: "htHTOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegLeftMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootLegLeftMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootLegLeftMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTOBase(on root: SCNNode) {
        if root.childNode(withName: "htHTOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootLegLeftMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootLegLeftMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegLeftMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
