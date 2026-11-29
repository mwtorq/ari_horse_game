import SceneKit
import UIKit

/// Soft HT SoftFullClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFullClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSGBlooms(on: root)
        addFSGStems(on: root)
        addFSGLeaves(on: root)
        addFSGBees(on: root)
        addFSGDew(on: root)
        addFSGGrass(on: root)
        addFSGButterfly(on: root)
        addFSGStone(on: root)
        addFSGSoil(on: root)
        addFSGCloth(on: root)
        addFSGBase(on: root)
        addFSGShadow(on: root)
        polishSoftFullClipBarnMossCrestMaterials(on: root)
    }

    private static func addFSGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFullClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSGStems(on root: SCNNode) {
        if root.childNode(withName: "htFSGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFullClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFullClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSGBees(on root: SCNNode) {
        if root.childNode(withName: "htFSGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFullClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSGDew(on root: SCNNode) {
        if root.childNode(withName: "htFSGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFullClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFullClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFullClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSGStone(on root: SCNNode) {
        if root.childNode(withName: "htFSGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFullClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFullClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFullClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSGBase(on root: SCNNode) {
        if root.childNode(withName: "htFSGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFullClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFullClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFullClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
